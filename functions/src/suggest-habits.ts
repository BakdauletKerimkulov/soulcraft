import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";
import { TaskDoc, TaskCategory } from "./core/task-schema";

const db = admin.firestore();

/** Maps focusAspect string to task categories to prioritize. */
const ASPECT_TO_CATEGORIES: Record<string, TaskCategory[]> = {
  focus: ["focus"],
  health: ["health"],
  creativity: ["creativity"],
  communication: ["communication"],
  family: ["family"],
  balance: ["focus", "health", "creativity", "communication", "family"],
};

/** Maps stat name to task category. */
const STAT_TO_CATEGORY: Record<string, TaskCategory> = {
  focus: "focus",
  communication: "communication",
  creativity: "creativity",
  physical: "health",
  family: "family",
};

/**
 * Returns 4 habit suggestions based on user's focusAspect and weakest stats.
 * Excludes habits the user already has (active or completed).
 */
export const suggestHabits = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  const uid = req.auth.uid;

  // ── Load user data ──
  const userSnap = await db.collection("users").doc(uid).get();
  const userData = userSnap.data() ?? {};
  const character = userData.character ?? {};
  const stats = character.stats ?? {};
  const focusAspect: string = character.focusAspect ?? "balance";

  // ── Load user's existing habits ──
  const habitsSnap = await db
    .collection("users")
    .doc(uid)
    .collection("habits")
    .get();
  const existingTaskIds = new Set(habitsSnap.docs.map((d) => d.data().taskId));

  // ── Load all habit templates from catalog ──
  const tasksSnap = await db
    .collection("tasks")
    .where("frequency", "==", "habit")
    .get();

  const allHabits = tasksSnap.docs
    .map((d) => d.data() as TaskDoc)
    .filter((t) => !existingTaskIds.has(t.id));

  if (allHabits.length === 0) {
    return { habits: [] };
  }

  // ── Score each habit ──
  const scored = allHabits.map((habit) => {
    let score = 0;

    // +3 if category matches focusAspect
    const priorityCategories = ASPECT_TO_CATEGORIES[focusAspect] ?? [];
    if (priorityCategories.includes(habit.category)) {
      score += 3;
    }

    // +2 for habits in user's weakest stat category
    const weakestCategory = findWeakestStatCategory(stats);
    if (weakestCategory && habit.category === weakestCategory) {
      score += 2;
    }

    // +1 variety bonus — spread across categories
    score += 1;

    return { habit, score };
  });

  // Sort by score descending, then shuffle within same score for variety
  scored.sort((a, b) => {
    if (b.score !== a.score) return b.score - a.score;
    return Math.random() - 0.5;
  });

  // Pick top 4, ensuring category diversity
  const selected: TaskDoc[] = [];
  const usedCategories = new Set<string>();

  // First pass: pick highest-scored with unique categories
  for (const { habit } of scored) {
    if (selected.length >= 4) break;
    if (!usedCategories.has(habit.category)) {
      selected.push(habit);
      usedCategories.add(habit.category);
    }
  }

  // Second pass: fill remaining slots if < 4
  for (const { habit } of scored) {
    if (selected.length >= 4) break;
    if (!selected.includes(habit)) {
      selected.push(habit);
    }
  }

  return {
    habits: selected.map((h) => ({
      taskId: h.id,
      title: h.title,
      description: h.description ?? "",
      icon: h.icon,
      category: h.category,
      habitTarget: h.habitTarget ?? 21,
      rewardCoins: h.rewardCoins,
      rewardExp: h.rewardExp,
    })),
  };
});

/** @internal Exported for testing. */
export function findWeakestStatCategory(
  stats: Record<string, number>
): TaskCategory | null {
  let minStat = Infinity;
  let weakestKey: string | null = null;

  for (const [key, value] of Object.entries(stats)) {
    if (typeof value === "number" && value < minStat) {
      minStat = value;
      weakestKey = key;
    }
  }

  return weakestKey ? (STAT_TO_CATEGORY[weakestKey] ?? null) : null;
}
