import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";
import { verifySession } from "./core/verification";
import { applyRewards } from "./core/progression";
import {
  applyTrust,
  DEFAULT_TRUST,
  rewardMultiplierForTrust,
  TrustScore,
} from "./core/trust";

const db = admin.firestore();

interface EvidenceEventPayload {
  type: string;
  timestamp: string; // ISO-8601 UTC
  metadata?: Record<string, unknown>;
}

interface CompleteTaskRequest {
  taskId: string;
  date: string;
  checkpointAnswers: Record<string, string>;
  sessionDurationSeconds: number;
  backgroundExits: number;

  /** Optional — set when the completion came from a timed/interactive session. */
  sessionId?: string;
  /** Optional — full audit trail for the session. */
  events?: EvidenceEventPayload[];
}

export const completeTask = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  const uid = req.auth.uid;

  const {
    taskId,
    date,
    checkpointAnswers,
    sessionDurationSeconds,
    backgroundExits,
    sessionId,
    events,
  } = req.data as CompleteTaskRequest;

  if (!taskId || !date) {
    throw new HttpsError("invalid-argument", "taskId and date are required");
  }

  // ── Load task from catalog ──
  const taskSnap = await db.collection("tasks").doc(taskId).get();
  if (!taskSnap.exists) {
    throw new HttpsError("not-found", `Task ${taskId} not found`);
  }
  const task = taskSnap.data()!;

  // ── Check not already completed ──
  const progressId = `${date}_${taskId}`;
  const userDoc = db.collection("users").doc(uid);
  const progressRef = userDoc.collection("taskProgress").doc(progressId);

  const progressSnap = await progressRef.get();
  if (progressSnap.exists && progressSnap.data()?.completed === true) {
    throw new HttpsError("already-exists", "Task already completed today");
  }

  // ── 1. Verification ──
  const lastCompletionSnap = await userDoc
    .collection("taskProgress")
    .where("taskId", "==", taskId)
    .where("completed", "==", true)
    .orderBy("completedAt", "desc")
    .limit(1)
    .get();

  const previousAnswers = lastCompletionSnap.empty
    ? null
    : lastCompletionSnap.docs[0].data().checkpointAnswers ?? null;

  const hasSelfReport =
    typeof task.selfReportTarget === "number" &&
    task.selfReportTarget > 1;

  const { flags, confidence } = verifySession(
    { sessionDurationSeconds, backgroundExits, checkpointAnswers, previousAnswers },
    {
      durationSeconds: task.verification?.durationSeconds ?? 0,
      maxBackgroundExits: task.verification?.maxBackgroundExits ?? 2,
      checkpointCount: (task.verification?.checkpoints ?? []).length,
      selfReport: hasSelfReport
        ? {
            cooldownSeconds: (task.selfReportCooldown as number) ?? 0,
            targetCount: task.selfReportTarget as number,
          }
        : undefined,
    }
  );

  // ── 2. Load user & trust ──
  const userSnap = await userDoc.get();
  const userData = userSnap.data() ?? {};
  const character = userData.character ?? {};
  const currentTrust: TrustScore = userData.trustScore ?? DEFAULT_TRUST;
  // Use PRE-update trust so this task's delta doesn't circularly inflate rewards.
  const trustMultiplier = rewardMultiplierForTrust(currentTrust.score);

  // ── 3. Progression (scaled by confidence × trust) ──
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

  // ── 4. Trust update ──
  const { newTrust, delta: trustDelta } = applyTrust(currentTrust, flags, taskId);

  // ── Atomic write ──
  const batch = db.batch();

  batch.set(
    progressRef,
    {
      taskId,
      date,
      completed: true,
      completedAt: admin.firestore.FieldValue.serverTimestamp(),
      checkpointAnswers: checkpointAnswers ?? {},
      confidenceScore: confidence,
      ...(sessionId ? { sessionId } : {}),
    },
    { merge: true }
  );

  const dailyTasksRef = userDoc.collection("dailyTasks").doc(date);
  const dailySnap = await dailyTasksRef.get();
  if (dailySnap.exists) {
    const tasks: { taskId: string; status: string }[] =
      dailySnap.data()!.tasks ?? [];
    batch.update(dailyTasksRef, {
      tasks: tasks.map((t) =>
        t.taskId === taskId ? { ...t, status: "completed" } : t
      ),
    });
  }

  batch.update(userDoc, {
    "character.coins": progression.newCoins,
    "character.exp": progression.newExp,
    "character.level": progression.newLevel,
    "character.stats": progression.newStats,
    trustScore: newTrust,
  });

  // ── 4. Evidence log (audit trail) ──
  if (sessionId) {
    const sessionRef = userDoc.collection("sessions").doc(sessionId);
    batch.set(
      sessionRef,
      {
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
      },
      { merge: false }
    );
  }

  // ── 5. Habit streak tracking ──
  if (task.frequency === "habit") {
    const habitRef = userDoc.collection("habits").doc(taskId);
    const habitSnap = await habitRef.get();

    if (habitSnap.exists && habitSnap.data()?.status === "active") {
      const habit = habitSnap.data()!;
      const lastDone = habit.lastDoneDate as string | null;
      const today = date;
      const target = habit.target as number ?? 21;

      // Calculate streak
      let newStreak = 1;
      if (lastDone) {
        const lastDate = new Date(lastDone);
        const todayDate = new Date(today);
        const diffMs = todayDate.getTime() - lastDate.getTime();
        const diffDays = Math.round(diffMs / (1000 * 60 * 60 * 24));
        if (diffDays === 1) {
          newStreak = (habit.currentStreak as number ?? 0) + 1;
        }
        // diffDays === 0 means same day (already done) — keep current streak
        if (diffDays === 0) {
          newStreak = habit.currentStreak as number ?? 1;
        }
      }

      const newCompletedDays = (habit.completedDays as number ?? 0) + 1;
      const bestStreak = Math.max(newStreak, habit.bestStreak as number ?? 0);
      const isCompleted = newCompletedDays >= target;

      batch.update(habitRef, {
        currentStreak: newStreak,
        bestStreak,
        completedDays: newCompletedDays,
        lastDoneDate: today,
        ...(isCompleted ? { status: "completed" } : {}),
      });
    }
  }

  await batch.commit();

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
    trustScore: {
      score: newTrust.score,
      totalCompleted: newTrust.totalCompleted,
      flagCount: newTrust.flagCount,
      lastUpdated: newTrust.lastUpdated.toDate().toISOString(),
      recentSignals: newTrust.recentSignals.map((s) => ({
        type: s.type,
        delta: s.delta,
        timestamp: s.timestamp.toDate().toISOString(),
        taskId: s.taskId,
        reason: s.reason,
      })),
    },
    levelUp: progression.levelUp,
    statBoosted: progression.statBoosted,
    sessionId: sessionId ?? null,
  };
});
