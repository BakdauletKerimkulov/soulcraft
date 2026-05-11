import {
  xpForLevel,
  totalXpAt,
  computeLevel,
  applyRewards,
  CharacterState,
  TaskReward,
} from "../core/progression";

describe("xpForLevel", () => {
  it("returns 100 * level", () => {
    expect(xpForLevel(1)).toBe(100);
    expect(xpForLevel(5)).toBe(500);
    expect(xpForLevel(10)).toBe(1000);
  });
});

describe("totalXpAt", () => {
  it("level 1 with 50 exp → 50", () => {
    expect(totalXpAt(1, 50)).toBe(50);
  });

  it("level 2 with 0 exp → 100 (level 1 = 100 xp)", () => {
    expect(totalXpAt(2, 0)).toBe(100);
  });

  it("level 3 with 50 exp → 100 + 200 + 50 = 350", () => {
    expect(totalXpAt(3, 50)).toBe(350);
  });
});

describe("computeLevel", () => {
  it("0 xp → level 1, exp 0", () => {
    expect(computeLevel(0)).toEqual({ level: 1, exp: 0 });
  });

  it("99 xp → level 1, exp 99", () => {
    expect(computeLevel(99)).toEqual({ level: 1, exp: 99 });
  });

  it("100 xp → level 2, exp 0", () => {
    expect(computeLevel(100)).toEqual({ level: 2, exp: 0 });
  });

  it("300 xp → level 1(100) + level 2(200) = 300 → level 3, exp 0", () => {
    expect(computeLevel(300)).toEqual({ level: 3, exp: 0 });
  });

  it("350 xp → level 3 with 50 remaining", () => {
    expect(computeLevel(350)).toEqual({ level: 3, exp: 50 });
  });

  it("round-trip: totalXpAt → computeLevel", () => {
    const total = totalXpAt(5, 42);
    const result = computeLevel(total);
    expect(result).toEqual({ level: 5, exp: 42 });
  });
});

describe("applyRewards", () => {
  const baseCharacter: CharacterState = {
    coins: 100,
    exp: 50,
    level: 1,
    stats: { focus: 10, communication: 10, creativity: 10, physical: 10, family: 10 },
  };

  const baseReward: TaskReward = {
    rewardCoins: 50,
    rewardExp: 30,
    category: "focus",
  };

  it("perfect confidence: full rewards", () => {
    const result = applyRewards(baseCharacter, baseReward, 1.0);
    expect(result.earnedCoins).toBe(50);
    expect(result.earnedExp).toBe(30);
    expect(result.newCoins).toBe(150);
    expect(result.rewardMultiplier).toBe(1.0);
  });

  it("half confidence: halved rewards", () => {
    const result = applyRewards(baseCharacter, baseReward, 0.5);
    expect(result.earnedCoins).toBe(25);
    expect(result.earnedExp).toBe(15);
  });

  it("trust multiplier scales rewards", () => {
    const result = applyRewards(baseCharacter, baseReward, 1.0, 1.2);
    expect(result.earnedCoins).toBe(60); // 50 * 1.2
    expect(result.earnedExp).toBe(36); // 30 * 1.2
    expect(result.rewardMultiplier).toBe(1.2);
  });

  it("confidence * trust stacks", () => {
    const result = applyRewards(baseCharacter, baseReward, 0.5, 0.8);
    // multiplier = 0.5 * 0.8 = 0.4
    expect(result.earnedCoins).toBe(20); // 50 * 0.4
    expect(result.earnedExp).toBe(12); // 30 * 0.4
    expect(result.rewardMultiplier).toBe(0.4);
  });

  it("stat boost when confidence >= 0.7", () => {
    const result = applyRewards(baseCharacter, baseReward, 0.8);
    expect(result.statBoosted).toBe("focus");
    expect(result.newStats.focus).toBe(11);
  });

  it("no stat boost when confidence < 0.7", () => {
    const result = applyRewards(baseCharacter, baseReward, 0.5);
    expect(result.statBoosted).toBeNull();
    expect(result.newStats.focus).toBe(10);
  });

  it("health category boosts physical stat", () => {
    const healthReward: TaskReward = { rewardCoins: 30, rewardExp: 20, category: "health" };
    const result = applyRewards(baseCharacter, healthReward, 1.0);
    expect(result.statBoosted).toBe("physical");
    expect(result.newStats.physical).toBe(11);
  });

  it("unknown category: no stat boost", () => {
    const unknownReward: TaskReward = { rewardCoins: 30, rewardExp: 20, category: "unknown" };
    const result = applyRewards(baseCharacter, unknownReward, 1.0);
    expect(result.statBoosted).toBeNull();
  });

  it("level up detection", () => {
    // Character at level 1 with 80 exp. Needs 100 to level up.
    const nearLevelUp: CharacterState = { ...baseCharacter, exp: 80 };
    const bigReward: TaskReward = { rewardCoins: 10, rewardExp: 25, category: "focus" };
    const result = applyRewards(nearLevelUp, bigReward, 1.0);
    expect(result.levelUp).toBe(true);
    expect(result.newLevel).toBe(2);
    expect(result.newExp).toBe(5); // 80 + 25 = 105 → level 2 with 5 remaining
  });

  it("no level up when not enough xp", () => {
    const result = applyRewards(baseCharacter, baseReward, 1.0);
    expect(result.levelUp).toBe(false);
    expect(result.newLevel).toBe(1);
    expect(result.newExp).toBe(80); // 50 + 30
  });

  it("zero confidence: zero rewards", () => {
    const result = applyRewards(baseCharacter, baseReward, 0.0);
    expect(result.earnedCoins).toBe(0);
    expect(result.earnedExp).toBe(0);
    expect(result.statBoosted).toBeNull();
  });
});
