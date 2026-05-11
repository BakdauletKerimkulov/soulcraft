import { verifySession, SessionData, TaskRules } from "../core/verification";

describe("verifySession", () => {
  const baseRules: TaskRules = {
    durationSeconds: 600,
    maxBackgroundExits: 3,
    checkpointCount: 2,
  };

  const goodSession: SessionData = {
    sessionDurationSeconds: 600,
    backgroundExits: 0,
    checkpointAnswers: { cp1: "answer1", cp2: "answer2" },
    previousAnswers: null,
  };

  it("perfect session: confidence 1.0, all flags clean", () => {
    const result = verifySession(goodSession, baseRules);
    expect(result.confidence).toBe(1.0);
    expect(result.flags.tooFast).toBe(false);
    expect(result.flags.manyBackgroundExits).toBe(false);
    expect(result.flags.passedAllCheckpoints).toBe(true);
    expect(result.flags.duplicateAnswer).toBe(false);
  });

  describe("tooFast flag", () => {
    it("flagged when session < 20% of expected duration", () => {
      const fast: SessionData = { ...goodSession, sessionDurationSeconds: 100 };
      const result = verifySession(fast, baseRules);
      expect(result.flags.tooFast).toBe(true);
      expect(result.confidence).toBeLessThanOrEqual(0.7);
    });

    it("not flagged when at exactly 20%", () => {
      const borderline: SessionData = { ...goodSession, sessionDurationSeconds: 120 };
      const result = verifySession(borderline, baseRules);
      expect(result.flags.tooFast).toBe(false);
    });

    it("not flagged when durationSeconds is 0 (no timer)", () => {
      const noTimerRules: TaskRules = { ...baseRules, durationSeconds: 0 };
      const fast: SessionData = { ...goodSession, sessionDurationSeconds: 1 };
      const result = verifySession(fast, noTimerRules);
      expect(result.flags.tooFast).toBe(false);
    });
  });

  describe("manyBackgroundExits flag", () => {
    it("flagged when exceeds max", () => {
      const manyExits: SessionData = { ...goodSession, backgroundExits: 4 };
      const result = verifySession(manyExits, baseRules);
      expect(result.flags.manyBackgroundExits).toBe(true);
      expect(result.confidence).toBeLessThanOrEqual(0.8);
    });

    it("not flagged at exactly max", () => {
      const atMax: SessionData = { ...goodSession, backgroundExits: 3 };
      const result = verifySession(atMax, baseRules);
      expect(result.flags.manyBackgroundExits).toBe(false);
    });
  });

  describe("passedAllCheckpoints flag", () => {
    it("true when all checkpoints answered", () => {
      const result = verifySession(goodSession, baseRules);
      expect(result.flags.passedAllCheckpoints).toBe(true);
    });

    it("false when fewer answers than checkpoints", () => {
      const missing: SessionData = {
        ...goodSession,
        checkpointAnswers: { cp1: "a" },
      };
      const result = verifySession(missing, baseRules);
      expect(result.flags.passedAllCheckpoints).toBe(false);
      expect(result.confidence).toBeLessThanOrEqual(0.7);
    });

    it("true when checkpointCount is 0", () => {
      const noCheckpoints: TaskRules = { ...baseRules, checkpointCount: 0 };
      const noAnswers: SessionData = { ...goodSession, checkpointAnswers: {} };
      const result = verifySession(noAnswers, noCheckpoints);
      expect(result.flags.passedAllCheckpoints).toBe(true);
    });
  });

  describe("duplicateAnswer flag", () => {
    it("flagged when answers match previous exactly", () => {
      const duplicate: SessionData = {
        ...goodSession,
        previousAnswers: { cp1: "answer1", cp2: "answer2" },
      };
      const result = verifySession(duplicate, baseRules);
      expect(result.flags.duplicateAnswer).toBe(true);
      expect(result.confidence).toBeLessThanOrEqual(0.8);
    });

    it("not flagged when no previous answers", () => {
      const result = verifySession(goodSession, baseRules);
      expect(result.flags.duplicateAnswer).toBe(false);
    });

    it("not flagged when answers differ", () => {
      const different: SessionData = {
        ...goodSession,
        previousAnswers: { cp1: "old_answer", cp2: "old_answer2" },
      };
      const result = verifySession(different, baseRules);
      expect(result.flags.duplicateAnswer).toBe(false);
    });

    it("not flagged when current answers empty", () => {
      const empty: SessionData = {
        ...goodSession,
        checkpointAnswers: {},
        previousAnswers: { cp1: "old" },
      };
      const result = verifySession(empty, baseRules);
      expect(result.flags.duplicateAnswer).toBe(false);
    });
  });

  describe("selfReport rules", () => {
    const selfReportRules: TaskRules = {
      durationSeconds: 0,
      maxBackgroundExits: 3,
      checkpointCount: 0,
      selfReport: { cooldownSeconds: 600, targetCount: 8 },
    };

    it("tooFast when span < required cooldown * (count-1)", () => {
      // Required: 600 * 7 = 4200 seconds
      const fast: SessionData = {
        ...goodSession,
        sessionDurationSeconds: 3000,
        checkpointAnswers: {},
      };
      const result = verifySession(fast, selfReportRules);
      expect(result.flags.tooFast).toBe(true);
    });

    it("not tooFast when span >= required", () => {
      const ok: SessionData = {
        ...goodSession,
        sessionDurationSeconds: 4200,
        checkpointAnswers: {},
      };
      const result = verifySession(ok, selfReportRules);
      expect(result.flags.tooFast).toBe(false);
    });

    it("self-report with targetCount=1: no cooldown requirement", () => {
      const singleTap: TaskRules = {
        ...selfReportRules,
        selfReport: { cooldownSeconds: 600, targetCount: 1 },
      };
      const fast: SessionData = {
        ...goodSession,
        sessionDurationSeconds: 0,
        checkpointAnswers: {},
      };
      const result = verifySession(fast, singleTap);
      expect(result.flags.tooFast).toBe(false);
    });
  });

  describe("confidence stacking", () => {
    it("multiple flags stack penalties", () => {
      const terrible: SessionData = {
        sessionDurationSeconds: 50,
        backgroundExits: 10,
        checkpointAnswers: {},
        previousAnswers: null,
      };
      const result = verifySession(terrible, baseRules);
      // tooFast (-0.3) + manyBgExits (-0.2) + !passedAll (-0.3) = 0.2
      expect(result.confidence).toBeCloseTo(0.2);
    });

    it("confidence does not go below 0", () => {
      const worst: SessionData = {
        sessionDurationSeconds: 10,
        backgroundExits: 100,
        checkpointAnswers: { cp1: "a", cp2: "b" },
        previousAnswers: { cp1: "a", cp2: "b" },
      };
      const result = verifySession(worst, baseRules);
      // tooFast (-0.3) + manyBg (-0.2) + duplicate (-0.2) = 0.3
      expect(result.confidence).toBeGreaterThanOrEqual(0.0);
    });
  });
});
