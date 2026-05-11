// Mock firebase-admin and firebase-functions before importing
jest.mock("firebase-admin", () => ({
  firestore: Object.assign(() => ({}), {
    Timestamp: {
      now: () => ({ toMillis: () => Date.now() }),
      fromMillis: (ms: number) => ({ toMillis: () => ms }),
    },
    FieldValue: { serverTimestamp: () => "SERVER_TIMESTAMP" },
  }),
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
jest.mock("firebase-functions/params", () => ({
  defineSecret: () => ({ value: () => "fake-key" }),
}));
jest.mock("@google/generative-ai", () => ({
  GoogleGenerativeAI: jest.fn(),
}));

import { formatAsNumberedList, buildValidationPrompt } from "../validate-text";
import type { AiConfig } from "../core/task-schema";

describe("formatAsNumberedList", () => {
  it("formats multi-line text as numbered list", () => {
    const text = "Идея один\nИдея два\nИдея три";
    expect(formatAsNumberedList(text)).toBe(
      "1. Идея один\n2. Идея два\n3. Идея три"
    );
  });

  it("skips empty lines", () => {
    const text = "Первая\n\n\nВторая\n";
    expect(formatAsNumberedList(text)).toBe("1. Первая\n2. Вторая");
  });

  it("trims whitespace from lines", () => {
    const text = "  Один  \n  Два  ";
    expect(formatAsNumberedList(text)).toBe("1. Один\n2. Два");
  });

  it("empty text returns quoted text", () => {
    expect(formatAsNumberedList("")).toBe('""');
  });

  it("whitespace-only text returns quoted original text", () => {
    const input = "   \n  \n  ";
    const result = formatAsNumberedList(input);
    // All lines are empty after trim → returns `"${text}"`
    expect(result).toBe(`"${input}"`);
  });

  it("single line", () => {
    expect(formatAsNumberedList("Just one line")).toBe("1. Just one line");
  });
});

describe("buildValidationPrompt", () => {
  const baseConfig: AiConfig = {
    systemPrompt: "Test prompt",
    minTextLength: 10,
  };

  it("builds basic prompt", () => {
    const result = buildValidationPrompt(baseConfig, "User answer");
    expect(result).toContain("User answer");
    expect(result).toContain("Ответ пользователя");
  });

  it("includes item count instruction when expectedItemCount set", () => {
    const config: AiConfig = { ...baseConfig, expectedItemCount: 10 };
    const result = buildValidationPrompt(config, "Item 1\nItem 2");
    expect(result).toContain("10 пунктов");
    expect(result).toContain("Посчитай");
  });

  it("formats as numbered list when expectedItemCount > 1", () => {
    const config: AiConfig = { ...baseConfig, expectedItemCount: 3 };
    const result = buildValidationPrompt(config, "Один\nДва\nТри");
    expect(result).toContain("1. Один");
    expect(result).toContain("2. Два");
    expect(result).toContain("3. Три");
  });

  it("includes follow-up context when provided", () => {
    const result = buildValidationPrompt(baseConfig, "Original answer", {
      question: "Какой именно?",
      answer: "Вот такой конкретный",
    });
    expect(result).toContain("Уточняющий вопрос");
    expect(result).toContain("Какой именно?");
    expect(result).toContain("Вот такой конкретный");
    expect(result).toContain("согласуется");
  });

  it("no follow-up section when followUp is undefined", () => {
    const result = buildValidationPrompt(baseConfig, "Simple answer");
    expect(result).not.toContain("Уточняющий вопрос");
  });
});
