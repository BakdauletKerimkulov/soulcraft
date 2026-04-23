/**
 * Daily task selection — pure logic, no Cloud Function wiring.
 *
 * Two strategies:
 *   1. AI (Gemini) picks tasks based on user profile + catalog
 *   2. Fallback scoring if AI is unavailable
 */

import { TaskDoc } from "./task-schema";
import { getGeminiModel } from "./gemini";

// ── Types ──

export interface UserProfile {
  personalityCode?: string;
  focusAspect?: string;
  level: number;
  stats: Record<string, number>;
  traitPercentages?: Record<string, number>;
}

export interface DailyTask {
  taskId: string;
  title: string;
  description: string;
  category: string;
  icon: string;
  rewardCoins: number;
  rewardExp: number;
  status: "pending" | "completed" | "expired";
}

export interface SelectionResult {
  tasks: DailyTask[];
  source: "ai" | "fallback";
}

// ── Public API ──

/**
 * Select 5–6 daily tasks: try AI first, fall back to scoring.
 */
export async function selectTasks(
  catalog: TaskDoc[],
  profile: UserProfile,
  recentTaskIds: string[]
): Promise<SelectionResult> {
  const dailyTasks = catalog.filter((t) => t.frequency === "daily");
  if (dailyTasks.length === 0) {
    return { tasks: [], source: "fallback" };
  }

  const aiIds = await selectWithAI(dailyTasks, profile, recentTaskIds);
  if (aiIds) {
    const idMap = new Map(dailyTasks.map((t) => [t.id, t]));
    const tasks = aiIds
      .map((id) => idMap.get(id))
      .filter((t): t is TaskDoc => t !== undefined)
      .map(toDailyTask);
    return { tasks, source: "ai" };
  }

  return {
    tasks: selectByScoring(dailyTasks, profile, recentTaskIds),
    source: "fallback",
  };
}

// ── AI selection ──

async function selectWithAI(
  catalog: TaskDoc[],
  profile: UserProfile,
  recentTaskIds: string[]
): Promise<string[] | null> {
  try {
    const model = getGeminiModel();

    const catalogSummary = catalog.map((t) => ({
      id: t.id,
      title: t.title,
      cat: t.category,
      level: t.verificationLevel,
    }));

    const statEntries = Object.entries(profile.stats);
    const weakestStat =
      statEntries.length > 0
        ? statEntries.sort((a, b) => a[1] - b[1])[0][0]
        : null;

    const userSummary = {
      personality: profile.personalityCode ?? "unknown",
      focus: profile.focusAspect ?? "focus",
      level: profile.level,
      stats: profile.stats,
      weakestStat,
      recentlyDone: recentTaskIds,
    };

    const result = await model.generateContent({
      contents: [
        {
          role: "user",
          parts: [
            {
              text:
                `Каталог заданий:\n${JSON.stringify(catalogSummary)}\n\n` +
                `Профиль пользователя:\n${JSON.stringify(userSummary)}`,
            },
          ],
        },
      ],
      systemInstruction: {
        role: "system",
        parts: [
          {
            text:
              "Ты подбираешь ежедневные задания для приложения саморазвития SoulCraft.\n\n" +
              "Правила:\n" +
              "1. Выбери 5–6 заданий из каталога\n" +
              "2. 2–3 задания из фокус-категории пользователя\n" +
              "3. 1–2 задания на прокачку слабого стата\n" +
              "4. Остальные — разнообразие из других категорий\n" +
              "5. Не повторяй задания из recentlyDone (если есть альтернативы)\n" +
              "6. Для уровня 1–3: предпочитай задания с level=basic/enhanced\n" +
              "7. Для уровня 7+: предпочитай enhanced/strict\n\n" +
              'Ответь ТОЛЬКО JSON: {"taskIds": ["id1", "id2", ...]}',
          },
        ],
      },
    });

    const text = result.response.text().trim();
    const match = text.match(/\{[\s\S]*\}/);
    if (!match) return null;

    const parsed = JSON.parse(match[0]) as { taskIds?: string[] };
    if (!Array.isArray(parsed.taskIds) || parsed.taskIds.length === 0) {
      return null;
    }

    const catalogIds = new Set(catalog.map((t) => t.id));
    const valid = parsed.taskIds.filter((id) => catalogIds.has(id));
    return valid.length >= 3 ? valid.slice(0, 6) : null;
  } catch (e) {
    console.warn("AI task selection failed, using fallback:", e);
    return null;
  }
}

// ── Scoring fallback ──

function selectByScoring(
  catalog: TaskDoc[],
  profile: UserProfile,
  recentTaskIds: string[]
): DailyTask[] {
  const scored = catalog.map((t) => {
    let score = 1.0;
    if (
      profile.focusAspect &&
      t.category === focusToCategory(profile.focusAspect)
    ) {
      score += 2.0;
    }
    if (recentTaskIds.includes(t.id)) {
      score -= 1.5;
    }
    score += Math.random() * 0.5;
    return { task: t, score };
  });

  scored.sort((a, b) => b.score - a.score);
  return scored.slice(0, Math.min(5, scored.length)).map(({ task }) =>
    toDailyTask(task)
  );
}

// ── Helpers ──

function toDailyTask(t: TaskDoc): DailyTask {
  return {
    taskId: t.id,
    title: t.title,
    description: t.description,
    category: t.category,
    icon: t.icon,
    rewardCoins: t.rewardCoins,
    rewardExp: t.rewardExp,
    status: "pending",
  };
}

function focusToCategory(focusAspect: string): string {
  const map: Record<string, string> = {
    focus: "focus",
    communication: "communication",
    creativity: "creativity",
    health: "health",
    physical: "health",
    family: "family",
  };
  return map[focusAspect.toLowerCase()] ?? focusAspect.toLowerCase();
}
