// Mock firebase-admin before importing
jest.mock("firebase-admin", () => ({
  firestore: () => ({}),
  initializeApp: jest.fn(),
}));
jest.mock("firebase-functions/https", () => ({
  onCall: jest.fn(),
  HttpsError: class extends Error {
    constructor(public code: string, message: string) {
      super(message);
    }
  },
}));

import { validateName, deriveHeroType, computeStats } from "../create-character";

describe("validateName", () => {
  it("valid name returns null", () => {
    expect(validateName("Герой")).toBeNull();
  });

  it("empty name returns error", () => {
    expect(validateName("")).toBe("Name required");
    expect(validateName("   ")).toBe("Name required");
  });

  it("name > 32 chars returns error", () => {
    const long = "A".repeat(33);
    expect(validateName(long)).toBe("Name too long (max 32 chars)");
  });

  it("name exactly 32 chars is valid", () => {
    expect(validateName("A".repeat(32))).toBeNull();
  });

  it("control characters are rejected", () => {
    expect(validateName("test\x00name")).toBe("Name contains invalid characters");
    expect(validateName("test\u200Bname")).toBe("Name contains invalid characters");
  });

  it("trims whitespace before validation", () => {
    expect(validateName("  Hero  ")).toBeNull();
  });
});

describe("deriveHeroType", () => {
  describe("from trait percentages", () => {
    it("dominant O → explorer", () => {
      expect(deriveHeroType(undefined, { O: 80, C: 50, E: 40, A: 30, N: 20 }))
        .toBe("explorer");
    });

    it("dominant C → warrior", () => {
      expect(deriveHeroType(undefined, { C: 90, O: 50, E: 40, A: 30, N: 20 }))
        .toBe("warrior");
    });

    it("dominant E → strategist", () => {
      expect(deriveHeroType(undefined, { E: 85, C: 50, O: 40, A: 30, N: 20 }))
        .toBe("strategist");
    });

    it("dominant A → healer", () => {
      expect(deriveHeroType(undefined, { A: 90, C: 50, O: 40, E: 30, N: 20 }))
        .toBe("healer");
    });

    it("dominant N → scholar", () => {
      expect(deriveHeroType(undefined, { N: 90, C: 50, O: 40, E: 30, A: 20 }))
        .toBe("scholar");
    });

    it("percentages take priority over code", () => {
      // Even with INTJ code (would be strategist), percentages win
      expect(deriveHeroType("INTJ", { O: 80, C: 50, E: 40, A: 30, N: 20 }))
        .toBe("explorer");
    });
  });

  describe("from personality code (fallback)", () => {
    it("null → warrior", () => {
      expect(deriveHeroType(undefined)).toBe("warrior");
    });

    it("NT codes → strategist", () => {
      expect(deriveHeroType("INTJ")).toBe("strategist");
      expect(deriveHeroType("ENTP")).toBe("strategist");
    });

    it("NF codes → healer", () => {
      expect(deriveHeroType("INFJ")).toBe("healer");
      expect(deriveHeroType("ENFP")).toBe("healer");
    });

    it("E+S → warrior", () => {
      expect(deriveHeroType("ESTJ")).toBe("warrior");
      expect(deriveHeroType("ESFP")).toBe("warrior");
    });

    it("I+S codes → scholar (SP unreachable)", () => {
      expect(deriveHeroType("ISTJ")).toBe("scholar");
      expect(deriveHeroType("ISFP")).toBe("scholar");
    });
  });

  describe("with empty percentages", () => {
    it("empty object falls back to code", () => {
      expect(deriveHeroType("INTJ", {})).toBe("strategist");
    });
  });
});

describe("computeStats", () => {
  it("undefined percentages → all 10", () => {
    const stats = computeStats(undefined);
    expect(stats).toEqual({
      focus: 10,
      communication: 10,
      creativity: 10,
      physical: 10,
      family: 10,
    });
  });

  it("maps Big Five to character stats", () => {
    const stats = computeStats({ C: 80, E: 60, O: 70, N: 30, A: 90 });
    // focus = clamp(80 * 0.5) = 40
    expect(stats.focus).toBe(40);
    // communication = clamp(60 * 0.5) = 30
    expect(stats.communication).toBe(30);
    // creativity = clamp(70 * 0.5) = 35
    expect(stats.creativity).toBe(35);
    // physical = clamp((100-30) * 0.5) = clamp(35) = 35
    expect(stats.physical).toBe(35);
    // family = clamp(90 * 0.5) = 45
    expect(stats.family).toBe(45);
  });

  it("clamps to min 5", () => {
    const stats = computeStats({ C: 0, E: 0, O: 0, N: 100, A: 0 });
    expect(stats.focus).toBe(5); // clamp(0) = 5
    expect(stats.physical).toBe(5); // clamp((100-100)*0.5) = clamp(0) = 5
  });

  it("clamps to max 50", () => {
    const stats = computeStats({ C: 200, E: 200, O: 200, N: -100, A: 200 });
    expect(stats.focus).toBe(50); // clamp(200*0.5=100) = 50
  });

  it("uses 50 as default when trait is missing", () => {
    const stats = computeStats({});
    // All default to clamp(50 * 0.5) = 25
    expect(stats.focus).toBe(25);
    expect(stats.communication).toBe(25);
    expect(stats.creativity).toBe(25);
    expect(stats.physical).toBe(25);
    expect(stats.family).toBe(25);
  });
});
