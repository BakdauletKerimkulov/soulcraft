/**
 * Character progression — pure functions, no Firestore dependency.
 * Handles XP, leveling, coin rewards, and stat boosts.
 */

// ── Leveling ──

export function xpForLevel(level: number): number {
  return 100 * level;
}

/** Total XP accumulated across all levels. */
export function totalXpAt(level: number, currentExp: number): number {
  let total = currentExp;
  for (let i = 1; i < level; i++) {
    total += xpForLevel(i);
  }
  return total;
}

export function computeLevel(totalExp: number): { level: number; exp: number } {
  let level = 1;
  let remaining = totalExp;
  while (remaining >= xpForLevel(level)) {
    remaining -= xpForLevel(level);
    level++;
  }
  return { level, exp: remaining };
}

// ── Category → stat field ──

const categoryStatMap: Record<string, string> = {
  focus: "focus",
  communication: "communication",
  creativity: "creativity",
  health: "physical",
  family: "family",
};

// ── Main ──

export interface CharacterState {
  coins: number;
  exp: number;
  level: number;
  stats: Record<string, number>;
}

export interface TaskReward {
  rewardCoins: number;
  rewardExp: number;
  category: string;
}

export interface ProgressionResult {
  earnedCoins: number;
  earnedExp: number;
  newCoins: number;
  newExp: number;
  newLevel: number;
  newStats: Record<string, number>;
  levelUp: boolean;
  statBoosted: string | null;
  /** Effective multiplier applied to coins/exp (confidence * trust). */
  rewardMultiplier: number;
}

/**
 * Compute new character state after completing a task.
 *
 * Rewards are scaled by:
 *   - `confidence` (quality of this specific session, 0–1)
 *   - `trustMultiplier` (user's accumulated trust, 0.5–1.2; default 1.0)
 *
 * Stat boost depends only on confidence — stats represent skill, not
 * reputation.
 */
export function applyRewards(
  character: CharacterState,
  reward: TaskReward,
  confidence: number,
  trustMultiplier: number = 1.0
): ProgressionResult {
  const multiplier = confidence * trustMultiplier;
  const earnedCoins = Math.round(reward.rewardCoins * multiplier);
  const earnedExp = Math.round(reward.rewardExp * multiplier);

  const newTotalExp = totalXpAt(character.level, character.exp) + earnedExp;
  const { level: newLevel, exp: newExp } = computeLevel(newTotalExp);

  // Stat boost: +1 to matching stat if confidence ≥ 0.7
  const statField = categoryStatMap[reward.category] ?? null;
  const statBoost = confidence >= 0.7 && statField ? 1 : 0;
  const newStats = { ...character.stats };
  if (statField && statBoost > 0) {
    newStats[statField] = (newStats[statField] ?? 10) + statBoost;
  }

  return {
    earnedCoins,
    earnedExp,
    newCoins: character.coins + earnedCoins,
    newExp,
    newLevel,
    newStats,
    levelUp: newLevel > character.level,
    statBoosted: statBoost > 0 ? statField : null,
    rewardMultiplier: multiplier,
  };
}
