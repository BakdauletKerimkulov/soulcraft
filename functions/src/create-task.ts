import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";
import { TaskDoc, validateTaskDoc } from "./core/task-schema";

const db = admin.firestore();

/**
 * Creates a task in the `/tasks` catalog.
 * Admin-only — requires custom claim `admin: true`.
 */
export const createTask = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  if (!req.auth.token.admin) {
    throw new HttpsError("permission-denied", "Admin access required");
  }

  const data = req.data as Record<string, unknown>;

  // ── Validate ──
  const errors = validateTaskDoc(data);
  if (errors.length > 0) {
    throw new HttpsError("invalid-argument", errors.join("; "));
  }

  // ── Build document ──
  const doc: TaskDoc = {
    id: (data.id as string) || "",
    title: data.title as string,
    description: (data.description as string) ?? "",
    icon: (data.icon as string) ?? "",
    category: data.category as TaskDoc["category"],
    frequency: (data.frequency as TaskDoc["frequency"]) ?? "daily",
    habitTarget: data.habitTarget as number | undefined,

    rewardCoins: data.rewardCoins as number,
    rewardExp: data.rewardExp as number,

    verificationType: data.verificationType as TaskDoc["verificationType"],
    verificationLevel: data.verificationLevel as TaskDoc["verificationLevel"],
    checkpoints: (data.checkpoints as TaskDoc["checkpoints"]) ?? [],

    // Passive
    durationSeconds: data.durationSeconds as number | undefined,
    maxBgExits: data.maxBgExits as number | undefined,
    maxBgSeconds: data.maxBgSeconds as number | undefined,
    hasAudio: data.hasAudio as boolean | undefined,
    sensorConfig: data.sensorConfig as TaskDoc["sensorConfig"],
    selfReportPrompt: data.selfReportPrompt as string | undefined,
    selfReportCooldown: data.selfReportCooldown as number | undefined,
    selfReportTarget: data.selfReportTarget as number | undefined,

    // Camera
    holdDuration: data.holdDuration as number | undefined,
    maxRetries: data.maxRetries as number | undefined,
    useFrontCamera: data.useFrontCamera as boolean | undefined,

    // Interaction
    trackAppFocus: data.trackAppFocus as boolean | undefined,
    requiresMedia: data.requiresMedia as boolean | undefined,
    aiConfig: data.aiConfig as TaskDoc["aiConfig"],

    // Hybrid
    includesCamera: data.includesCamera as boolean | undefined,
  };

  // ── Write ──
  const id = doc.id || db.collection("tasks").doc().id;
  await db.collection("tasks").doc(id).set({ ...doc, id });

  return { id };
});
