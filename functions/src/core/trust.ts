/**
 * Trust score — pure functions, no Firestore dependency.
 * Evaluates user trustworthiness based on session behavior.
 */

import * as admin from "firebase-admin";
import type { VerificationFlags } from "./verification";

// ── Types ──

export interface TrustSignal {
  type: string;
  delta: number;
  timestamp: admin.firestore.Timestamp;
  taskId: string;
  reason: string;
}

export interface TrustScore {
  score: number;
  totalCompleted: number;
  flagCount: number;
  lastUpdated: admin.firestore.Timestamp;
  recentSignals: TrustSignal[];
}

export interface TrustResult {
  newTrust: TrustScore;
  delta: number;
  reason: string;
}

export const DEFAULT_TRUST: TrustScore = {
  score: 0.5,
  totalCompleted: 0,
  flagCount: 0,
  lastUpdated: admin.firestore.Timestamp.now(),
  recentSignals: [],
};

/**
 * Coins/XP multiplier based on a trust score bucket.
 * Must match the client-side `TrustScore.rewardMultiplier` getter.
 */
export function rewardMultiplierForTrust(score: number): number {
  if (score >= 0.8) return 1.2;
  if (score >= 0.5) return 1.0;
  if (score >= 0.3) return 0.8;
  return 0.5;
}

// ── Logic ──

function computeDelta(flags: VerificationFlags): { delta: number; reason: string } {
  let delta = 0;
  let reason = "normal";

  // Positive
  delta += 0.01;
  if (flags.passedAllCheckpoints) delta += 0.005;

  // Negative
  if (flags.tooFast) {
    delta -= 0.05;
    reason = "too_fast";
  }
  if (flags.duplicateAnswer) {
    delta -= 0.03;
    reason = "duplicate_answer";
  }
  if (flags.manyBackgroundExits) delta -= 0.02;

  return { delta, reason };
}

/**
 * Compute updated trust score from verification flags.
 */
export function applyTrust(
  current: TrustScore,
  flags: VerificationFlags,
  taskId: string,
  /** 0.0–1.0: how much this task's delta affects trust. Default 1.0. */
  trustWeight = 1.0
): TrustResult {
  const { delta: rawDelta, reason } = computeDelta(flags);
  const delta = rawDelta * Math.max(0, Math.min(1, trustWeight));

  const signal: TrustSignal = {
    type: delta >= 0 ? "completion_positive" : "completion_negative",
    delta,
    timestamp: admin.firestore.Timestamp.now(),
    taskId,
    reason,
  };

  const newTrust: TrustScore = {
    score: Math.min(1.0, Math.max(0.0, current.score + delta)),
    totalCompleted: current.totalCompleted + 1,
    flagCount: current.flagCount + (delta < -0.02 ? 1 : 0),
    lastUpdated: admin.firestore.Timestamp.now(),
    recentSignals: [signal, ...current.recentSignals.slice(0, 49)],
  };

  return { newTrust, delta, reason };
}
