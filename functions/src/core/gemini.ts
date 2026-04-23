/**
 * Shared Gemini 2.0 Flash configuration.
 *
 * Both `validateText` and `generateDailyTasks` import from here so the
 * secret is defined once and the model constructor is consistent.
 */

import { defineSecret } from "firebase-functions/params";
import { GoogleGenerativeAI } from "@google/generative-ai";

export const geminiApiKey = defineSecret("GEMINI_API_KEY");

export function getGeminiModel() {
  return new GoogleGenerativeAI(geminiApiKey.value()).getGenerativeModel({
    model: "gemini-2.0-flash",
  });
}
