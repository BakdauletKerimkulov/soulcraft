import { onCall, HttpsError } from "firebase-functions/https";
import { onSchedule } from "firebase-functions/scheduler";
import * as admin from "firebase-admin";
import { geminiApiKey } from "./core/gemini";
import { selectTasks, UserProfile, DailyTask } from "./core/task-selection";
import { TaskDoc } from "./core/task-schema";

const db = admin.firestore();

// ── Date helpers (UTC+6 Almaty) ──

function todayDateString(): string {
  const now = new Date();
  const offset = 6 * 60 * 60 * 1000;
  return new Date(now.getTime() + offset).toISOString().slice(0, 10);
}

function yesterdayDateString(): string {
  const now = new Date();
  const offset = 6 * 60 * 60 * 1000;
  return new Date(now.getTime() + offset - 86400000).toISOString().slice(0, 10);
}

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
    // Index may not exist yet — treat as empty history.
    console.warn("loadRecentHistory failed, returning empty:", e);
    return [];
  }
}

async function loadCatalog(): Promise<TaskDoc[]> {
  const snap = await db.collection("tasks").get();
  return snap.docs.map((doc) => ({ ...doc.data(), id: doc.id }) as TaskDoc);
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
    const date = todayDateString();

    const docRef = db
      .collection("users")
      .doc(uid)
      .collection("dailyTasks")
      .doc(date);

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
      tasks,
      generatedAt: admin.firestore.FieldValue.serverTimestamp(),
      source,
    });

    return { date, tasks, cached: false, source };
  }
);

// ══════════════════════════════════════════════
//  2. Scheduler: generate for ALL users at 5:00 AM Almaty
// ══════════════════════════════════════════════

export const scheduledGenerateTasks = onSchedule(
  {
    schedule: "0 23 * * *",
    timeZone: "Asia/Almaty",
    secrets: [geminiApiKey],
  },
  async () => {
    const date = todayDateString();
    const catalog = await loadCatalog();

    const usersSnap = await db
      .collection("users")
      .where("character", "!=", null)
      .get();

    const batch = db.batch();
    let count = 0;

    for (const userDoc of usersSnap.docs) {
      const uid = userDoc.id;
      const docRef = db
        .collection("users")
        .doc(uid)
        .collection("dailyTasks")
        .doc(date);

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

      const recentTaskIds = await loadRecentHistory(uid, 3);
      const { tasks, source } = await selectTasks(catalog, profile, recentTaskIds);

      batch.set(docRef, {
        uid,
        date,
        tasks,
        generatedAt: admin.firestore.FieldValue.serverTimestamp(),
        source,
      });

      count++;
      if (count % 400 === 0) await batch.commit();
    }

    if (count % 400 !== 0) await batch.commit();
    console.log(`Generated daily tasks for ${count} users on ${date}`);
  }
);

// ══════════════════════════════════════════════
//  3. Scheduler: expire yesterday's unfinished tasks
// ══════════════════════════════════════════════

export const scheduledExpireTasks = onSchedule(
  {
    schedule: "0 2 * * *",
    timeZone: "Asia/Almaty",
  },
  async () => {
    const yesterday = yesterdayDateString();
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
