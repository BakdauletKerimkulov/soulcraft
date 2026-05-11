/**
 * Task document schema — source of truth for `/tasks/{id}`.
 *
 * Both client (Flutter) and server (Cloud Functions) read these documents.
 * Client constructs sealed Verification class from flat fields.
 * Server uses durationSeconds/maxBgExits/checkpoints for verifySession().
 */

// ── Enums ──

export type TaskCategory =
  | "focus"
  | "communication"
  | "creativity"
  | "health"
  | "family";

export type TaskFrequency = "daily" | "weekly" | "epic" | "habit";

export type VerificationType = "passive" | "camera" | "interaction" | "hybrid";

export type VerificationLevel = "basic" | "enhanced" | "strict";

export type CheckpointType = "tap" | "breathe" | "question" | "text" | "photo";

// ── Sub-configs ──

export interface TaskCheckpoint {
  id: string;
  type: CheckpointType;
  /** When to show (0.0–1.0). Null = standalone (interaction-only). */
  atProgress?: number;
  prompt: string;
}

export interface AiConfig {
  systemPrompt: string;
  minTextLength: number;
  expectedItemCount?: number;
  askFollowUp?: boolean;
}

export interface SensorConfig {
  /** 'steps' | 'sleep' | 'heartRate' */
  metric: string;
  target: number;
  checkIntervalMinutes?: number;
}

// ── Task Document ──

export interface TaskDoc {
  // ── Identity ──
  id: string;
  title: string;
  description: string;
  icon: string;
  category: TaskCategory;
  frequency: TaskFrequency;
  habitTarget?: number;

  // ── Rewards ──
  rewardCoins: number;
  rewardExp: number;

  // ── Verification ──
  verificationType: VerificationType;
  verificationLevel: VerificationLevel;
  checkpoints: TaskCheckpoint[];

  // ── Passive params ──
  durationSeconds?: number;
  maxBgExits?: number;
  maxBgSeconds?: number;
  hasAudio?: boolean;
  sensorConfig?: SensorConfig;
  selfReportPrompt?: string;
  selfReportCooldown?: number;
  selfReportTarget?: number;
  /** 0.0–1.0: how much this task affects trust delta. Default 1.0. */
  selfReportTrustWeight?: number;

  // ── Camera params ──
  holdDuration?: number;
  maxRetries?: number;
  useFrontCamera?: boolean;

  // ── Interaction params ──
  trackAppFocus?: boolean;
  requiresMedia?: boolean;
  aiConfig?: AiConfig;

  // ── Hybrid params ──
  includesCamera?: boolean;
}

// ── Validation ──

export function validateTaskDoc(data: Record<string, unknown>): string[] {
  const errors: string[] = [];

  if (!data.title || typeof data.title !== "string") {
    errors.push("title is required");
  }
  if (!data.category || !["focus", "communication", "creativity", "health", "family"].includes(data.category as string)) {
    errors.push("category must be one of: focus, communication, creativity, health, family");
  }
  if (!data.verificationType || !["passive", "camera", "interaction", "hybrid"].includes(data.verificationType as string)) {
    errors.push("verificationType must be one of: passive, camera, interaction, hybrid");
  }
  if (!data.verificationLevel || !["basic", "enhanced", "strict"].includes(data.verificationLevel as string)) {
    errors.push("verificationLevel must be one of: basic, enhanced, strict");
  }
  if (typeof data.rewardCoins !== "number" || data.rewardCoins < 0) {
    errors.push("rewardCoins must be a non-negative number");
  }
  if (typeof data.rewardExp !== "number" || data.rewardExp < 0) {
    errors.push("rewardExp must be a non-negative number");
  }

  // Type-specific validation
  const type = data.verificationType as string;

  if (type === "passive" && !data.durationSeconds && !data.sensorConfig && !data.selfReportPrompt) {
    errors.push("passive tasks need durationSeconds, sensorConfig, or selfReportPrompt");
  }
  if (type === "camera" && (!data.holdDuration || typeof data.holdDuration !== "number")) {
    errors.push("camera tasks require holdDuration");
  }
  if (type === "interaction" && (!data.checkpoints || !(data.checkpoints as unknown[]).length)) {
    errors.push("interaction tasks require at least one checkpoint");
  }
  if (type === "hybrid" && (!data.durationSeconds || typeof data.durationSeconds !== "number")) {
    errors.push("hybrid tasks require durationSeconds");
  }

  return errors;
}
