import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";

const db = admin.firestore();

interface CreateCharacterRequest {
  name: string;
  gender: string;
  skinTone: string;
  personalityCode?: string;
  traitPercentages?: Record<string, number>;
  focusAspect?: string;
}

type HeroType = "warrior" | "strategist" | "healer" | "explorer" | "scholar";

const VALID_GENDERS = new Set(["male", "female"]);
const VALID_SKIN_TONES = new Set(["light", "tan", "brown", "dark"]);
const VALID_FOCUS_ASPECTS = new Set([
  "focus", "communication", "creativity", "health", "family", "balance",
]);

/** @internal Exported for testing. */
export function validateName(name: string): string | null {
  const trimmed = name.trim();
  if (trimmed.length === 0) return "Name required";
  if (trimmed.length > 32) return "Name too long (max 32 chars)";
  if (/[\x00-\x1F\x7F\u200B-\u200D\uFEFF]/.test(trimmed)) {
    return "Name contains invalid characters";
  }
  return null;
}

/** @internal Exported for testing. */
export function deriveHeroType(code: string | undefined, pct?: Record<string, number>): HeroType {
  // If we have trait percentages, pick dominant trait.
  if (pct && Object.keys(pct).length > 0) {
    const entries = Object.entries(pct).sort((a, b) => b[1] - a[1]);
    const dominant = entries[0][0];
    switch (dominant) {
      case "O": return "explorer";
      case "C": return "warrior";
      case "E": return "strategist";
      case "A": return "healer";
      case "N": return "scholar";
    }
  }
  // Fallback to MBTI code.
  if (!code) return "warrior";
  if (code.includes("NT")) return "strategist";
  if (code.includes("NF")) return "healer";
  if (code.startsWith("E") && code.includes("S")) return "warrior";
  if (code.includes("SP")) return "explorer";
  return "scholar";
}

/** @internal Exported for testing. */
export function computeStats(pct: Record<string, number> | undefined) {
  if (!pct) {
    return { focus: 10, communication: 10, creativity: 10, physical: 10, family: 10 };
  }
  const clamp = (v: number) => Math.max(5, Math.min(50, Math.round(v * 0.5)));
  return {
    focus: clamp(pct["C"] ?? 50),
    communication: clamp(pct["E"] ?? 50),
    creativity: clamp(pct["O"] ?? 50),
    physical: clamp(100 - (pct["N"] ?? 50)),
    family: clamp(pct["A"] ?? 50),
  };
}

export const createCharacter = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  const uid = req.auth.uid;
  const {
    name, gender, skinTone, personalityCode, traitPercentages, focusAspect,
  } = req.data as CreateCharacterRequest;

  // ── Validate ──
  const nameError = validateName(name ?? "");
  if (nameError) throw new HttpsError("invalid-argument", nameError);

  if (!VALID_GENDERS.has(gender)) {
    throw new HttpsError("invalid-argument", `Invalid gender: ${gender}`);
  }
  if (!VALID_SKIN_TONES.has(skinTone)) {
    throw new HttpsError("invalid-argument", `Invalid skinTone: ${skinTone}`);
  }
  if (focusAspect && !VALID_FOCUS_ASPECTS.has(focusAspect)) {
    throw new HttpsError("invalid-argument", `Invalid focusAspect: ${focusAspect}`);
  }

  // ── Transaction: check-then-set atomically ──
  const userRef = db.collection("users").doc(uid);

  await db.runTransaction(async (tx) => {
    const snap = await tx.get(userRef);
    const existing = snap.data();

    if (!existing) {
      throw new HttpsError("failed-precondition", "User document not found — sign in again");
    }
    if (existing.character) {
      throw new HttpsError("already-exists", "Character already created");
    }
    if (existing.testPassed !== true) {
      throw new HttpsError("failed-precondition", "Complete personality test first");
    }

    const heroType = deriveHeroType(personalityCode, traitPercentages);
    const stats = computeStats(traitPercentages);

    const character = {
      name: name.trim(),
      gender,
      heroType,
      skinTone,
      level: 1,
      exp: 0,
      coins: 100,
      premiumCoins: 0,
      isPremium: false,
      equippedSkin: null,
      stats,
      personalityCode: personalityCode ?? null,
      traitPercentages: traitPercentages ?? null,
      focusAspect: focusAspect ?? null,
    };

    tx.update(userRef, {
      character,
      memberSince: admin.firestore.FieldValue.serverTimestamp(),
    });
  });

  return { success: true };
});
