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

import { findWeakestStatCategory } from "../suggest-habits";

describe("findWeakestStatCategory", () => {
  it("returns category for the lowest stat", () => {
    const stats = { focus: 15, communication: 20, creativity: 10, physical: 25, family: 18 };
    expect(findWeakestStatCategory(stats)).toBe("creativity");
  });

  it("physical stat maps to health category", () => {
    const stats = { focus: 20, communication: 20, creativity: 20, physical: 5, family: 20 };
    expect(findWeakestStatCategory(stats)).toBe("health");
  });

  it("returns null for empty stats", () => {
    expect(findWeakestStatCategory({})).toBeNull();
  });

  it("picks first when multiple stats tie", () => {
    const stats = { focus: 10, communication: 10 };
    const result = findWeakestStatCategory(stats);
    // Either focus or communication — both are valid
    expect(["focus", "communication"]).toContain(result);
  });

  it("ignores non-numeric values", () => {
    const stats = { focus: 10, communication: "high" as unknown as number };
    expect(findWeakestStatCategory(stats)).toBe("focus");
  });

  it("returns null for unknown stat names", () => {
    const stats = { unknown: 5 };
    expect(findWeakestStatCategory(stats)).toBeNull();
  });

  it("maps all known stat keys correctly", () => {
    expect(findWeakestStatCategory({ focus: 1 })).toBe("focus");
    expect(findWeakestStatCategory({ communication: 1 })).toBe("communication");
    expect(findWeakestStatCategory({ creativity: 1 })).toBe("creativity");
    expect(findWeakestStatCategory({ physical: 1 })).toBe("health");
    expect(findWeakestStatCategory({ family: 1 })).toBe("family");
  });
});
