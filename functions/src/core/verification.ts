/**
 * Session verification — pure functions, no Firestore dependency.
 * Reusable across completeTask, analyzeCheckpoint, etc.
 */

export interface SessionData {
  sessionDurationSeconds: number;
  backgroundExits: number;
  checkpointAnswers: Record<string, string>;
  /** Answers from previous completion of the same task (null if first time). */
  previousAnswers: Record<string, string> | null;
  /** 0.0–1.0 confidence from camera posture analysis (camera tasks only). */
  cameraConfidence?: number;
}

export interface SelfReportRules {
  cooldownSeconds: number;
  targetCount: number;
}

export interface TaskRules {
  durationSeconds: number;
  maxBackgroundExits: number;
  checkpointCount: number;
  /** Optional — present for multi-tap self-report tasks (e.g. water x8). */
  selfReport?: SelfReportRules;
  /** True if this is a camera-verified task. */
  isCamera?: boolean;
}

export interface VerificationFlags {
  tooFast: boolean;
  duplicateAnswer: boolean;
  manyBackgroundExits: boolean;
  passedAllCheckpoints: boolean;
  /** Camera task submitted without valid posture confidence. */
  lowCameraConfidence: boolean;
}

export interface VerificationResult {
  flags: VerificationFlags;
  confidence: number;
}

export function verifySession(
  session: SessionData,
  rules: TaskRules
): VerificationResult {
  // ── Multi-tap self-report rule (overrides timed-session tooFast check) ──
  // Total span between first and last tap must be at least
  // cooldownSeconds * (targetCount - 1) — same rule enforced client-side.
  let tooFastFromSelfReport = false;
  if (rules.selfReport && rules.selfReport.targetCount > 1) {
    const required =
      rules.selfReport.cooldownSeconds *
      Math.max(0, rules.selfReport.targetCount - 1);
    if (required > 0 && session.sessionDurationSeconds < required) {
      tooFastFromSelfReport = true;
    }
  }

  const flags: VerificationFlags = {
    tooFast:
      tooFastFromSelfReport ||
      (rules.durationSeconds > 0 &&
        session.sessionDurationSeconds < rules.durationSeconds * 0.2),
    manyBackgroundExits: session.backgroundExits > rules.maxBackgroundExits,
    passedAllCheckpoints:
      rules.checkpointCount === 0 ||
      Object.keys(session.checkpointAnswers ?? {}).length >=
        rules.checkpointCount,
    duplicateAnswer:
      session.previousAnswers != null &&
      Object.keys(session.checkpointAnswers ?? {}).length > 0 &&
      JSON.stringify(session.previousAnswers) ===
        JSON.stringify(session.checkpointAnswers),
    lowCameraConfidence:
      !!rules.isCamera &&
      (session.cameraConfidence == null || session.cameraConfidence < 0.5),
  };

  let confidence = 1.0;
  if (flags.tooFast) confidence -= 0.3;
  if (flags.manyBackgroundExits) confidence -= 0.2;
  if (flags.duplicateAnswer) confidence -= 0.2;
  if (!flags.passedAllCheckpoints) confidence -= 0.3;
  if (flags.lowCameraConfidence) confidence -= 0.3;
  confidence = Math.max(0.0, confidence);

  return { flags, confidence };
}
