import { validateTaskDoc } from "../core/task-schema";

describe("validateTaskDoc", () => {
  const validPassive: Record<string, unknown> = {
    title: "Медитация",
    category: "focus",
    verificationType: "passive",
    verificationLevel: "enhanced",
    rewardCoins: 40,
    rewardExp: 25,
    durationSeconds: 600,
  };

  it("valid passive task: no errors", () => {
    expect(validateTaskDoc(validPassive)).toEqual([]);
  });

  it("missing title", () => {
    const errors = validateTaskDoc({ ...validPassive, title: undefined });
    expect(errors).toContain("title is required");
  });

  it("empty string title", () => {
    const errors = validateTaskDoc({ ...validPassive, title: "" });
    expect(errors).toContain("title is required");
  });

  it("invalid category", () => {
    const errors = validateTaskDoc({ ...validPassive, category: "magic" });
    expect(errors).toContain(
      "category must be one of: focus, communication, creativity, health, family"
    );
  });

  it("missing category", () => {
    const errors = validateTaskDoc({ ...validPassive, category: undefined });
    expect(errors.some((e) => e.includes("category"))).toBe(true);
  });

  it("invalid verificationType", () => {
    const errors = validateTaskDoc({ ...validPassive, verificationType: "magic" });
    expect(errors.some((e) => e.includes("verificationType"))).toBe(true);
  });

  it("invalid verificationLevel", () => {
    const errors = validateTaskDoc({ ...validPassive, verificationLevel: "extreme" });
    expect(errors.some((e) => e.includes("verificationLevel"))).toBe(true);
  });

  it("negative rewardCoins", () => {
    const errors = validateTaskDoc({ ...validPassive, rewardCoins: -10 });
    expect(errors.some((e) => e.includes("rewardCoins"))).toBe(true);
  });

  it("rewardCoins not a number", () => {
    const errors = validateTaskDoc({ ...validPassive, rewardCoins: "ten" });
    expect(errors.some((e) => e.includes("rewardCoins"))).toBe(true);
  });

  it("negative rewardExp", () => {
    const errors = validateTaskDoc({ ...validPassive, rewardExp: -5 });
    expect(errors.some((e) => e.includes("rewardExp"))).toBe(true);
  });

  describe("type-specific validation", () => {
    it("passive without duration/sensor/selfReport", () => {
      const noEngine: Record<string, unknown> = {
        ...validPassive,
        durationSeconds: undefined,
      };
      const errors = validateTaskDoc(noEngine);
      expect(errors.some((e) => e.includes("passive"))).toBe(true);
    });

    it("passive with sensorConfig is valid", () => {
      const withSensor: Record<string, unknown> = {
        ...validPassive,
        durationSeconds: undefined,
        sensorConfig: { metric: "steps", target: 10000 },
      };
      expect(validateTaskDoc(withSensor)).toEqual([]);
    });

    it("passive with selfReportPrompt is valid", () => {
      const withReport: Record<string, unknown> = {
        ...validPassive,
        durationSeconds: undefined,
        selfReportPrompt: "Выпей стакан воды",
      };
      expect(validateTaskDoc(withReport)).toEqual([]);
    });

    it("camera without holdDuration", () => {
      const camera: Record<string, unknown> = {
        ...validPassive,
        verificationType: "camera",
      };
      const errors = validateTaskDoc(camera);
      expect(errors.some((e) => e.includes("camera") && e.includes("holdDuration"))).toBe(true);
    });

    it("camera with holdDuration is valid", () => {
      const camera: Record<string, unknown> = {
        ...validPassive,
        verificationType: "camera",
        holdDuration: 30,
      };
      expect(validateTaskDoc(camera)).toEqual([]);
    });

    it("interaction without checkpoints", () => {
      const interaction: Record<string, unknown> = {
        ...validPassive,
        verificationType: "interaction",
        checkpoints: [],
      };
      const errors = validateTaskDoc(interaction);
      expect(errors.some((e) => e.includes("interaction") && e.includes("checkpoint"))).toBe(true);
    });

    it("interaction with checkpoints is valid", () => {
      const interaction: Record<string, unknown> = {
        ...validPassive,
        verificationType: "interaction",
        checkpoints: [{ id: "cp1", type: "text", prompt: "Напиши" }],
      };
      expect(validateTaskDoc(interaction)).toEqual([]);
    });

    it("hybrid without durationSeconds", () => {
      const hybrid: Record<string, unknown> = {
        ...validPassive,
        verificationType: "hybrid",
        durationSeconds: undefined,
      };
      const errors = validateTaskDoc(hybrid);
      expect(errors.some((e) => e.includes("hybrid"))).toBe(true);
    });

    it("hybrid with durationSeconds is valid", () => {
      const hybrid: Record<string, unknown> = {
        ...validPassive,
        verificationType: "hybrid",
        durationSeconds: 1800,
      };
      expect(validateTaskDoc(hybrid)).toEqual([]);
    });
  });

  it("multiple errors accumulate", () => {
    const bad: Record<string, unknown> = {
      // missing title, bad category, bad type, bad level, bad rewards
    };
    const errors = validateTaskDoc(bad);
    expect(errors.length).toBeGreaterThanOrEqual(4);
  });

  it("all valid categories accepted", () => {
    for (const cat of ["focus", "communication", "creativity", "health", "family"]) {
      expect(validateTaskDoc({ ...validPassive, category: cat })).toEqual([]);
    }
  });

  it("all valid verification types accepted", () => {
    const configs: Record<string, Record<string, unknown>> = {
      passive: { durationSeconds: 600 },
      camera: { holdDuration: 30 },
      interaction: { checkpoints: [{ id: "x", type: "tap", prompt: "tap" }] },
      hybrid: { durationSeconds: 1800 },
    };
    for (const [type, extra] of Object.entries(configs)) {
      const doc = { ...validPassive, verificationType: type, ...extra };
      expect(validateTaskDoc(doc)).toEqual([]);
    }
  });
});
