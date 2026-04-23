import { onCall, HttpsError } from "firebase-functions/https";
import { onSchedule } from "firebase-functions/scheduler";
import * as admin from "firebase-admin";
import { geminiApiKey } from "./core/gemini";
import { selectTasks, UserProfile, DailyTask } from "./core/task-selection";
import { loadCatalog } from "./core/task-catalog";
import { dateStringInTimezone, validateRequestedDate } from "./core/date";

const db = admin.firestore();

// ── Data loaders ──

async function loadUserProfile(uid: string): Promise<UserProfile> {
  const snap = await db.collection("users").doc(uid).get();
  const character = snap.data()?.character ?? {};
  return {
    personalityCode: character.personalityCode,
    focusAspect: character.focusAspect,
    level: character.level ?? 1,
    stats: character.stats ?? {},
    traitPercentages: character.traitPercentages,
  };
}

async function loadRecentHistory(uid: string, days: number): Promise<string[]> {
  try {
    const cutoff = new Date();
    cutoff.setDate(cutoff.getDate() - days);
    const snap = await db
      .collection("users")
      .doc(uid)
      .collection("taskProgress")
      .where("completed", "==", true)
      .where("completedAt", ">=", admin.firestore.Timestamp.fromDate(cutoff))
      .get();
    return snap.docs.map((doc) => doc.data().taskId as string);
  } catch (e) {
    console.warn("loadRecentHistory failed, returning empty:", e);
    return [];
  }
}

// ══════════════════════════════════════════════
//  1. Callable: generate today's tasks for the calling user
// ══════════════════════════════════════════════

export const generateDailyTasks = onCall(
  { secrets: [geminiApiKey] },
  async (req) => {
    if (!req.auth) {
      throw new HttpsError("unauthenticated", "Login required");
    }
    const uid = req.auth.uid;

    // Client sends date + timezone; fall back to Almaty if missing.
    const timezone = (req.data?.timezone as string) || "Asia/Almaty";
    const date = (req.data?.date as string) ||
      dateStringInTimezone(new Date(), timezone);

    if (!validateRequestedDate(date, timezone)) {
      throw new HttpsError(
        "invalid-argument",
        `Requested date ${date} is too far from today in ${timezone}`
      );
    }

    const docRef = db
      .collection("users")
      .doc(uid)
      .collection("dailyTasks")
      .doc(date);

    // Idempotent check.
    const existing = await docRef.get();
    if (existing.exists) {
      return { date, tasks: existing.data()!.tasks, cached: true };
    }

    const [profile, recentTaskIds, catalog] = await Promise.all([
      loadUserProfile(uid),
      loadRecentHistory(uid, 3),
      loadCatalog(),
    ]);

    const { tasks, source } = await selectTasks(catalog, profile, recentTaskIds);

    await docRef.set({
      uid,
      date,
      timezone,
      tasks,
      generatedAt: admin.firestore.FieldValue.serverTimestamp(),
      source,
    });

    return { date, tasks, cached: false, source };
  }
);

// ══════════════════════════════════════════════
//  2. Scheduler: generate for ALL users nightly
// ══════════════════════════════════════════════

export const scheduledGenerateTasks = onSchedule(
  {
    schedule: "0 23 * * *",
    timeZone: "UTC",
    secrets: [geminiApiKey],
  },
  async () => {
    const catalog = await loadCatalog();
    let processed = 0;

    const usersSnap = await db
      .collection("users")
      .where("character", "!=", null)
      .get();

    for (const userDoc of usersSnap.docs) {
      const uid = userDoc.id;
      const userTz = (userDoc.data().timezone as string) || "Asia/Almaty";
      const tomorrow = dateStringInTimezone(
        new Date(Date.now() + 24 * 3600 * 1000),
        userTz
      );

      const docRef = db
        .collection("users")
        .doc(uid)
        .collection("dailyTasks")
        .doc(tomorrow);

      try {
        const existing = await docRef.get();
        if (existing.exists) continue;

        const character = userDoc.data().character ?? {};
        const profile: UserProfile = {
          personalityCode: character.personalityCode,
          focusAspect: character.focusAspect,
          level: character.level ?? 1,
          stats: character.stats ?? {},
          traitPercentages: character.traitPercentages,
        };

        const recentIds = await loadRecentHistory(uid, 3);
        const { tasks, source } = await selectTasks(catalog, profile, recentIds);

        await docRef.set({
          uid,
          date: tomorrow,
          timezone: userTz,
          tasks,
          generatedAt: admin.firestore.FieldValue.serverTimestamp(),
          source,
        });
        processed++;
      } catch (e) {
        console.error(`Failed to generate for ${uid}:`, e);
      }
    }

    console.log(`Scheduled generation: processed ${processed} users`);
  }
);

// ══════════════════════════════════════════════
//  3. Scheduler: expire yesterday's unfinished tasks
// ══════════════════════════════════════════════

export const scheduledExpireTasks = onSchedule(
  {
    schedule: "0 2 * * *",
    timeZone: "UTC",
  },
  async () => {
    const yesterday = dateStringInTimezone(
      new Date(Date.now() - 24 * 3600 * 1000),
      "UTC"
    );

    const usersSnap = await db
      .collection("users")
      .where("character", "!=", null)
      .get();

    let expired = 0;

    for (const userDoc of usersSnap.docs) {
      const docRef = db
        .collection("users")
        .doc(userDoc.id)
        .collection("dailyTasks")
        .doc(yesterday);

      const snap = await docRef.get();
      if (!snap.exists) continue;

      const tasks: DailyTask[] = snap.data()!.tasks ?? [];
      let changed = false;
      const updated = tasks.map((t) => {
        if (t.status === "pending") {
          changed = true;
          expired++;
          return { ...t, status: "expired" as const };
        }
        return t;
      });

      if (changed) await docRef.update({ tasks: updated });
    }

    console.log(`Expired ${expired} tasks for ${yesterday}`);
  }
);
