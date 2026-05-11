import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";
import * as crypto from "crypto";
import { AiConfig } from "./core/task-schema";
import { geminiApiKey, getGeminiModel } from "./core/gemini";

const db = admin.firestore();

/** Cache TTL for validation results. */
const CACHE_TTL_MS = 24 * 60 * 60 * 1000; // 24h

interface ValidateRequest {
  taskId: string;
  checkpointId: string;
  text: string;

  /** When present, this call is the second pass of an askFollowUp flow. */
  previousQuestion?: string;
  previousAnswer?: string;
}

interface ValidateResponse {
  valid: boolean;
  feedback: string;

  /** Set on the first pass when aiConfig.askFollowUp is true. */
  requiresFollowUp?: boolean;
  followUpQuestion?: string;
}

interface CachedResult {
  valid: boolean;
  feedback: string;
  requiresFollowUp?: boolean;
  followUpQuestion?: string;
  createdAt: admin.firestore.Timestamp;
  expiresAt: admin.firestore.Timestamp;
  taskId: string;
  checkpointId: string;
  promptHash: string;
}

/**
 * Validates user text submission using Gemini.
 *
 * Caching strategy (two layers — client cache lives in SessionCheckpointView):
 *   - Firestore `validationCache/{key}` lookup before calling Gemini.
 *   - Key = SHA-256 of (taskId, checkpointId, text, previousAnswer, promptHash).
 *   - Including `promptHash` auto-invalidates cache when the system prompt is
 *     re-seeded, without requiring manual cleanup.
 *   - 24h TTL on cache entries (manual `expiresAt` check — no Firestore TTL
 *     policy needed).
 *
 * Two-phase flow when `aiConfig.askFollowUp === true`:
 *   1. Client sends initial `text`. Server responds with
 *      `{ requiresFollowUp: true, followUpQuestion }`.
 *   2. Client sends the follow-up answer as `text` plus
 *      `previousQuestion` + `previousAnswer` for context.
 *      Server returns final `{ valid, feedback }`.
 */
export const validateText = onCall<ValidateRequest>(
  { secrets: [geminiApiKey] },
  async (req): Promise<ValidateResponse> => {
    if (!req.auth) {
      throw new HttpsError("unauthenticated", "Login required");
    }

    const { taskId, checkpointId, text, previousQuestion, previousAnswer } =
      req.data;

    if (!taskId || !text) {
      throw new HttpsError("invalid-argument", "taskId and text are required");
    }

    // ── Load task & aiConfig ──
    const taskSnap = await db.collection("tasks").doc(taskId).get();
    if (!taskSnap.exists) {
      throw new HttpsError("not-found", "Task not found");
    }

    const taskData = taskSnap.data()!;
    const aiConfig = taskData.aiConfig as AiConfig | undefined;

    if (!aiConfig) {
      return { valid: true, feedback: "" };
    }

    // ── Client-side checks (apply to first-pass input only) ──
    const isFollowUpPass = !!previousAnswer;
    if (
      !isFollowUpPass &&
      aiConfig.minTextLength &&
      text.trim().length < aiConfig.minTextLength
    ) {
      return {
        valid: false,
        feedback: `Текст слишком короткий. Минимум ${aiConfig.minTextLength} символов.`,
      };
    }

    // ── Cache lookup ──
    const promptHash = shortHash(aiConfig.systemPrompt);
    const cacheKey = computeCacheKey({
      taskId,
      checkpointId,
      text,
      previousAnswer,
      promptHash,
    });
    const cacheRef = db.collection("validationCache").doc(cacheKey);

    const cachedSnap = await cacheRef.get();
    if (cachedSnap.exists) {
      const cached = cachedSnap.data() as CachedResult;
      const now = Date.now();
      if (cached.expiresAt.toMillis() > now) {
        await logValidation(req.auth.uid, {
          taskId,
          checkpointId,
          textLength: text.length,
          phase: "cache_hit",
          valid: cached.valid,
          cacheKey,
        });
        return {
          valid: cached.valid,
          feedback: cached.feedback,
          requiresFollowUp: cached.requiresFollowUp,
          followUpQuestion: cached.followUpQuestion,
        };
      }
      // Expired — fall through and overwrite.
    }

    const model = getGeminiModel();

    // ── Phase 1: generate follow-up question ──
    if (aiConfig.askFollowUp && !isFollowUpPass) {
      const followUpQuestion = await generateFollowUp(model, aiConfig, text);
      if (followUpQuestion) {
        const response: ValidateResponse = {
          valid: true,
          feedback: "",
          requiresFollowUp: true,
          followUpQuestion,
        };
        await Promise.all([
          writeCache(cacheRef, {
            ...response,
            taskId,
            checkpointId,
            promptHash,
          }),
          logValidation(req.auth.uid, {
            taskId,
            checkpointId,
            textLength: text.length,
            phase: "followup_generated",
            followUpQuestion,
          }),
        ]);
        return response;
      }
      // If follow-up generation failed, fall through to normal validation.
    }

    // ── Phase 2 / single-pass: validate full interaction ──
    const userPrompt = buildValidationPrompt(
      aiConfig,
      isFollowUpPass ? previousAnswer! : text,
      isFollowUpPass
        ? { question: previousQuestion ?? "", answer: text }
        : undefined
    );

    const result = await model.generateContent({
      contents: [{ role: "user", parts: [{ text: userPrompt }] }],
      systemInstruction: {
        role: "system",
        parts: [
          {
            text: `${aiConfig.systemPrompt}\n\nОтветь строго в формате JSON: {"valid": true/false, "feedback": "..."}. Feedback — краткое объяснение на русском (1-2 предложения). Если valid=true, feedback может быть пустым или содержать похвалу.`,
          },
        ],
      },
    });

    const responseText = result.response.text().trim();

    try {
      const jsonMatch = responseText.match(/\{[\s\S]*\}/);
      if (!jsonMatch) throw new Error("No JSON found");
      const parsed = JSON.parse(jsonMatch[0]) as {
        valid: boolean;
        feedback: string;
      };

      const response: ValidateResponse = {
        valid: !!parsed.valid,
        feedback: parsed.feedback ?? "",
      };

      await Promise.all([
        writeCache(cacheRef, {
          ...response,
          taskId,
          checkpointId,
          promptHash,
        }),
        logValidation(req.auth.uid, {
          taskId,
          checkpointId,
          textLength: text.length,
          phase: isFollowUpPass ? "followup_final" : "single",
          valid: parsed.valid,
          feedback: parsed.feedback,
        }),
      ]);

      return response;
    } catch {
      // Accept on parse failure (don't block user due to AI glitch).
      return { valid: true, feedback: "" };
    }
  }
);

// ── Caching helpers ──

/**
 * Stable SHA-256 key. Normalises whitespace so minor formatting changes
 * (trailing newline, extra spaces) still hit the same cache entry.
 */
function computeCacheKey(parts: {
  taskId: string;
  checkpointId: string;
  text: string;
  previousAnswer?: string;
  promptHash: string;
}): string {
  const normalised = [
    parts.taskId,
    parts.checkpointId,
    parts.text.trim().replace(/\s+/g, " "),
    (parts.previousAnswer ?? "").trim().replace(/\s+/g, " "),
    parts.promptHash,
  ].join("|");
  return crypto.createHash("sha256").update(normalised).digest("hex");
}

function shortHash(input: string): string {
  return crypto.createHash("sha256").update(input).digest("hex").slice(0, 12);
}

async function writeCache(
  ref: admin.firestore.DocumentReference,
  payload: Omit<CachedResult, "createdAt" | "expiresAt"> & {
    requiresFollowUp?: boolean;
    followUpQuestion?: string;
  }
): Promise<void> {
  try {
    const now = admin.firestore.Timestamp.now();
    const expires = admin.firestore.Timestamp.fromMillis(
      now.toMillis() + CACHE_TTL_MS
    );
    await ref.set({
      valid: payload.valid,
      feedback: payload.feedback,
      ...(payload.requiresFollowUp !== undefined
        ? { requiresFollowUp: payload.requiresFollowUp }
        : {}),
      ...(payload.followUpQuestion !== undefined
        ? { followUpQuestion: payload.followUpQuestion }
        : {}),
      taskId: payload.taskId,
      checkpointId: payload.checkpointId,
      promptHash: payload.promptHash,
      createdAt: now,
      expiresAt: expires,
    });
  } catch {
    // Cache write failures must not block the validation response.
  }
}

// ── Gemini helpers ──

async function generateFollowUp(
  model: ReturnType<typeof getGeminiModel>,
  config: AiConfig,
  text: string
): Promise<string | null> {
  try {
    const result = await model.generateContent({
      contents: [
        {
          role: "user",
          parts: [
            {
              text: `Пользователь только что ответил: "${text}"`,
            },
          ],
        },
      ],
      systemInstruction: {
        role: "system",
        parts: [
          {
            text:
              `${config.systemPrompt}\n\n` +
              `Твоя задача: задать ОДИН короткий уточняющий вопрос по-русски, ` +
              `чтобы проверить подлинность ответа.\n\n` +
              `Требования к вопросу:\n` +
              `• Цепляется за конкретную деталь в ответе пользователя (имя, место, тема, эмоция)\n` +
              `• Требует подробность, которую нельзя выдумать мгновенно\n` +
              `• Краткий: одна фраза, до 15 слов\n` +
              `• Открытый: без «да/нет», не «расскажи больше»\n\n` +
              `Плохие примеры (НЕ используй):\n` +
              `• «Расскажи подробнее»\n` +
              `• «Что ты имеешь в виду?»\n` +
              `• «Это правда?»\n\n` +
              `Хорошие примеры (стиль):\n` +
              `• «Как мама отреагировала на твои слова?»\n` +
              `• «Какое именно упражнение ты делал?»\n` +
              `• «О чём конкретно вы говорили с Аней?»\n\n` +
              `Ответ строго в JSON: {"question": "..."}`,
          },
        ],
      },
    });
    const responseText = result.response.text().trim();
    const match = responseText.match(/\{[\s\S]*\}/);
    if (!match) return null;
    const parsed = JSON.parse(match[0]) as { question?: string };
    const q = (parsed.question ?? "").trim();
    return q.length > 0 ? q : null;
  } catch {
    return null;
  }
}

/** @internal Exported for testing. */
export function buildValidationPrompt(
  config: AiConfig,
  text: string,
  followUp?: { question: string; answer: string }
): string {
  const body =
    config.expectedItemCount && config.expectedItemCount > 1
      ? formatAsNumberedList(text)
      : `"${text}"`;

  let prompt = `Ответ пользователя:\n\n${body}`;

  if (config.expectedItemCount) {
    prompt += `\n\nОжидается около ${config.expectedItemCount} пунктов. Посчитай пункты и оцени каждый.`;
  }

  if (followUp) {
    prompt += `\n\n── Уточняющий вопрос ──\nВопрос системы: "${followUp.question}"`;
    prompt += `\nОтвет пользователя: "${followUp.answer}"`;
    prompt +=
      `\n\nОцени весь диалог целиком: согласуется ли уточнение с исходным ответом, ` +
      `звучит ли как реальный опыт, нет ли противоречий или шаблонных фраз?`;
  }

  return prompt;
}

/**
 * Break user text into numbered lines so the model can easily count and
 * cross-reference items when `expectedItemCount` is set.
 */
/** @internal Exported for testing. */
export function formatAsNumberedList(text: string): string {
  const items = text
    .split(/\r?\n/)
    .map((line) => line.trim())
    .filter((line) => line.length > 0);

  if (items.length === 0) {
    return `"${text}"`;
  }

  return items.map((item, i) => `${i + 1}. ${item}`).join("\n");
}

async function logValidation(
  uid: string,
  payload: Record<string, unknown>
): Promise<void> {
  try {
    await db.collection("users").doc(uid).collection("validationLogs").add({
      ...payload,
      timestamp: admin.firestore.FieldValue.serverTimestamp(),
    });
  } catch {
    // Logging failures must not block the validation response.
  }
}
