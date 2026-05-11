import { rewardMultiplierForTrust } from "../core/trust";

describe("rewardMultiplierForTrust", () => {
  it("score >= 0.8 → 1.2x", () => {
    expect(rewardMultiplierForTrust(0.9)).toBe(1.2);
    expect(rewardMultiplierForTrust(0.8)).toBe(1.2);
  });

  it("score 0.5..0.79 → 1.0x", () => {
    expect(rewardMultiplierForTrust(0.6)).toBe(1.0);
    expect(rewardMultiplierForTrust(0.5)).toBe(1.0);
  });

  it("score 0.3..0.49 → 0.8x", () => {
    expect(rewardMultiplierForTrust(0.35)).toBe(0.8);
    expect(rewardMultiplierForTrust(0.3)).toBe(0.8);
  });

  it("score < 0.3 → 0.5x", () => {
    expect(rewardMultiplierForTrust(0.1)).toBe(0.5);
    expect(rewardMultiplierForTrust(0.0)).toBe(0.5);
  });
});
