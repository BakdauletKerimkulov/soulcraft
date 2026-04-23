import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";

const db = admin.firestore();

const MAX_ACTIVE_HABITS = 2;

interface ActivateHabitRequest {
  taskId: string;
  title: string;
  icon?: string;
  category: string;
  habitTarget: number;
}

/**
 * Activates a habit for the user.
 * Enforces maximum of 2 active habits.
 * Writes to `/users/{uid}/habits/{taskId}`.
 */
export const activateHabit = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  const uid = req.auth.uid;
  const { taskId, title, icon, category, habitTarget } =
    req.data as ActivateHabitRequest;

  if (!taskId || !title || !category) {
    throw new HttpsError(
      "invalid-argument",
      "taskId, title, and category are required"
    );
  }

  const habitsRef = db.collection("users").doc(uid).collection("habits");

  // ── Check active habit count ──
  const activeSnap = await habitsRef
    .where("status", "==", "active")
    .get();

  if (activeSnap.size >= MAX_ACTIVE_HABITS) {
    throw new HttpsError(
      "resource-exhausted",
      `Максимум ${MAX_ACTIVE_HABITS} активных привычки`
    );
  }

  // ── Check not already active ──
  const existingSnap = await habitsRef.doc(taskId).get();
  if (existingSnap.exists && existingSnap.data()?.status === "active") {
    throw new HttpsError("already-exists", "Привычка уже активна");
  }

  // ── Verify task exists in catalog ──
  const taskSnap = await db.collection("tasks").doc(taskId).get();
  if (!taskSnap.exists) {
    throw new HttpsError("not-found", "Task not found in catalog");
  }

  // ── Create habit document ──
  await habitsRef.doc(taskId).set({
    taskId,
    title,
    icon: icon ?? null,
    category,
    status: "active",
    currentStreak: 0,
    bestStreak: 0,
    target: habitTarget ?? 21,
    completedDays: 0,
    lastDoneDate: null,
    createdAt: admin.firestore.FieldValue.serverTimestamp(),
  });

  return { success: true };
});
