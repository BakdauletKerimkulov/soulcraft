import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";
import * as crypto from "crypto";
import { verifySession } from "./core/verification";
import { applyRewards } from "./core/progression";
import {
  applyTrust,
  DEFAULT_TRUST,
  rewardMultiplierForTrust,
  TrustScore,
} from "./core/trust";
import { loadCatalog } from "./core/task-catalog";

const db = admin.firestore();

interface EvidenceEventPayload {
  type: string;
  timestamp: string;
  metadata?: Record<string, unknown>;
}

interface CompleteTaskRequest {
  taskId: string;
  date: string;
  checkpointAnswers: Record<string, string>;
  sessionDurationSeconds: number;
  backgroundExits: number;
  sessionId?: string;
  events?: EvidenceEventPayload[];
  /** 0.0–1.0 confidence from camera posture analysis (camera tasks only). */
  cameraConfidence?: number;
}

export const completeTask = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  const uid = req.auth.uid;

  const {
    taskId, date, checkpointAnswers, sessionDurationSeconds,
    backgroundExits, sessionId, events, cameraConfidence,
  } = req.data as CompleteTaskRequest;

  if (!taskId || !date) {
    throw new HttpsError("invalid-argument", "taskId and date are required");
  }

  // Load task from cached catalog (1 read, cached across invocations).
  const catalog = await loadCatalog();
  const task = catalog.find((t) => t.id === taskId);
  if (!task) {
    throw new HttpsError("not-found", `Task ${taskId} not found`);
  }

  // Load previous answers for duplicate detection (outside tx — it's a query).
  // Gracefully degrade if the composite index is not yet built.
  let previousAnswers: Record<string, string> | null = null;
  try {
    const lastCompletionSnap = await db
      .collection("users").doc(uid)
      .collection("taskProgress")
      .where("taskId", "==", taskId)
      .where("completed", "==", true)
      .orderBy("completedAt", "desc")
      .limit(1)
      .get();
    previousAnswers = lastCompletionSnap.empty
      ? null
      : (lastCompletionSnap.docs[0].data().checkpointAnswers ?? null);
  } catch (e) {
    console.warn("Could not load previous answers (index may be building):", e);
  }

  // ── AI validation gate: if task has aiConfig, require a valid cache entry ──
  if (task.aiConfig && checkpointAnswers && Object.keys(checkpointAnswers).length > 0) {
    const promptHash = crypto.createHash("sha256")
      .update(task.aiConfig.systemPrompt)
      .digest("hex")
      .slice(0, 12);

    // Check at least one checkpoint answer has a valid cache entry.
    const answerTexts = Object.values(checkpointAnswers);
    let hasValidCache = false;
    for (const text of answerTexts) {
      const normalised = [
        taskId,
        Object.keys(checkpointAnswers)[answerTexts.indexOf(text)] ?? "",
        text.trim().replace(/\s+/g, " "),
        "",
        promptHash,
      ].join("|");
      const cacheKey = crypto.createHash("sha256").update(normalised).digest("hex");
      const cacheSnap = await db.collection("validationCache").doc(cacheKey).get();
      if (cacheSnap.exists && cacheSnap.data()?.valid === true) {
        hasValidCache = true;
        break;
      }
    }

    if (!hasValidCache) {
      throw new HttpsError(
        "failed-precondition",
        "Text answer was not validated by AI. Please submit your answer for review first."
      );
    }
  }

  // ── Transaction: all reads first, then all writes ──
  const result = await db.runTransaction(async (tx) => {
    const userRef = db.collection("users").doc(uid);
    const progressId = `${date}_${taskId}`;
    const progressRef = userRef.collection("taskProgress").doc(progressId);
    const dailyTasksRef = userRef.collection("dailyTasks").doc(date);

    const [userSnap, progressSnap, dailySnap] = await Promise.all([
      tx.get(userRef),
      tx.get(progressRef),
      tx.get(dailyTasksRef),
    ]);

    // Idempotency.
    if (progressSnap.exists && progressSnap.data()?.completed === true) {
      throw new HttpsError("already-exists", "Task already completed");
    }

    // ── Verification ──
    const hasSelfReport =
      typeof task.selfReportTarget === "number" && task.selfReportTarget > 1;

    const isCamera = task.verificationType === "camera";

    const { flags, confidence } = verifySession(
      { sessionDurationSeconds, backgroundExits, checkpointAnswers, previousAnswers, cameraConfidence },
      {
        durationSeconds: task.durationSeconds ?? 0,
        maxBackgroundExits: task.maxBgExits ?? 2,
        checkpointCount: (task.checkpoints ?? []).length,
        isCamera,
        selfReport: hasSelfReport
          ? {
              cooldownSeconds: task.selfReportCooldown ?? 0,
              targetCount: task.selfReportTarget as number,
            }
          : undefined,
      }
    );

    // ── Progression ──
    const userData = userSnap.data() ?? {};
    const character = userData.character ?? {};
    const currentTrust: TrustScore = userData.trustScore ?? DEFAULT_TRUST;
    const trustMultiplier = rewardMultiplierForTrust(currentTrust.score);

    const progression = applyRewards(
      {
        coins: character.coins ?? 0,
        exp: character.exp ?? 0,
        level: character.level ?? 1,
        stats: character.stats ?? {},
      },
      {
        rewardCoins: task.rewardCoins ?? 0,
        rewardExp: task.rewardExp ?? 0,
        category: task.category ?? "",
      },
      confidence,
      trustMultiplier
    );

    // ── Trust ──
    const selfReportTrustWeight =
      typeof task.selfReportTrustWeight === "number"
        ? task.selfReportTrustWeight
        : 1.0;
    const { newTrust, delta: trustDelta } = applyTrust(
      currentTrust, flags, taskId, selfReportTrustWeight
    );

    // ── Writes ──

    tx.set(progressRef, {
      taskId,
      date,
      completed: true,
      completedAt: admin.firestore.FieldValue.serverTimestamp(),
      checkpointAnswers: checkpointAnswers ?? {},
      confidenceScore: confidence,
      ...(sessionId ? { sessionId } : {}),
    });

    if (dailySnap.exists) {
      const tasks: Array<{ taskId: string; status: string }> =
        dailySnap.data()!.tasks ?? [];
      tx.update(dailyTasksRef, {
        tasks: tasks.map((t) =>
          t.taskId === taskId ? { ...t, status: "completed" } : t
        ),
      });
    }

    tx.update(userRef, {
      "character.coins": progression.newCoins,
      "character.exp": progression.newExp,
      "character.level": progression.newLevel,
      "character.stats": progression.newStats,
      trustScore: newTrust,
    });

    if (sessionId) {
      const sessionRef = userRef.collection("sessions").doc(sessionId);
      tx.set(sessionRef, {
        sessionId,
        taskId,
        date,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        sessionDurationSeconds,
        backgroundExits,
        success: true,
        confidenceScore: confidence,
        flags,
        trustDelta,
        trustScoreAfter: newTrust.score,
        checkpointAnswers: checkpointAnswers ?? {},
        events: (events ?? []).map((e) => ({
          type: e.type,
          timestamp: e.timestamp,
          metadata: e.metadata ?? {},
        })),
      });
    }

    // Habit streak.
    if (task.frequency === "habit") {
      const habitRef = userRef.collection("habits").doc(taskId);
      const habitSnap = await tx.get(habitRef);
      if (habitSnap.exists && habitSnap.data()?.status === "active") {
        const habit = habitSnap.data()!;
        const lastDone = habit.lastDoneDate as string | null;
        const target = (habit.target as number) ?? 21;

        let newStreak = 1;
        if (lastDone) {
          const diffDays = Math.round(
            (new Date(date).getTime() - new Date(lastDone).getTime()) / 86400000
          );
          if (diffDays === 1) newStreak = ((habit.currentStreak as number) ?? 0) + 1;
          if (diffDays === 0) newStreak = (habit.currentStreak as number) ?? 1;
        }

        const newCompletedDays = ((habit.completedDays as number) ?? 0) + 1;
        const bestStreak = Math.max(newStreak, (habit.bestStreak as number) ?? 0);

        tx.update(habitRef, {
          currentStreak: newStreak,
          bestStreak,
          completedDays: newCompletedDays,
          lastDoneDate: date,
          ...(newCompletedDays >= target ? { status: "completed" } : {}),
        });
      }
    }

    return {
      earnedCoins: progression.earnedCoins,
      earnedExp: progression.earnedExp,
      newLevel: progression.newLevel,
      newExp: progression.newExp,
      newCoins: progression.newCoins,
      newStats: progression.newStats,
      confidence,
      trustDelta,
      trustMultiplier,
      rewardMultiplier: progression.rewardMultiplier,
      levelUp: progression.levelUp,
      statBoosted: progression.statBoosted,
      sessionId: sessionId ?? null,
    };
  });

  return result;
});
