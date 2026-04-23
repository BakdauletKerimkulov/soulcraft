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

function deriveHeroType(code: string | undefined): HeroType {
  if (!code) return "warrior";
  if (code.includes("NT")) return "strategist";
  if (code.includes("NF")) return "healer";
  if (code.startsWith("E") && code.includes("S")) return "warrior";
  if (code.includes("SP")) return "explorer";
  return "scholar";
}

function computeStats(pct: Record<string, number> | undefined) {
  if (!pct) {
    return { focus: 10, communication: 10, creativity: 10, physical: 10, family: 10 };
  }
  const clamp = (v: number) => Math.max(5, Math.min(50, Math.round(v)));
  return {
    focus: clamp((pct["C"] ?? 50) * 0.5),
    communication: clamp((pct["E"] ?? 50) * 0.5),
    creativity: clamp((pct["O"] ?? 50) * 0.5),
    physical: clamp((100 - (pct["N"] ?? 50)) * 0.5),
    family: clamp((pct["A"] ?? 50) * 0.5),
  };
}

export const createCharacter = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  const uid = req.auth.uid;
  const {
    name,
    gender,
    skinTone,
    personalityCode,
    traitPercentages,
    focusAspect,
  } = req.data as CreateCharacterRequest;

  if (!name || !gender || !skinTone) {
    throw new HttpsError("invalid-argument", "name, gender, and skinTone are required");
  }

  // Prevent creating a second character
  const userSnap = await db.collection("users").doc(uid).get();
  if (userSnap.exists && userSnap.data()?.character) {
    throw new HttpsError("already-exists", "Character already exists");
  }

  const heroType = deriveHeroType(personalityCode);
  const stats = computeStats(traitPercentages);

  const now = new Date();
  const months = [
    "Январь", "Февраль", "Март", "Апрель", "Май", "Июнь",
    "Июль", "Август", "Сентябрь", "Октябрь", "Ноябрь", "Декабрь",
  ];
  const memberSince = `${months[now.getMonth()]} ${now.getFullYear()}`;

  const character = {
    name: name.trim() || "Герой",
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
    memberSince,
    personalityCode: personalityCode ?? null,
    traitPercentages: traitPercentages ?? null,
    focusAspect: focusAspect ?? null,
  };

  await db.collection("users").doc(uid).set(
    { character },
    { merge: true }
  );

  return character;
});
