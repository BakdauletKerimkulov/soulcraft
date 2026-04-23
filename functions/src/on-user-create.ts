import * as admin from "firebase-admin";
import { beforeUserCreated, HttpsError } from "firebase-functions/v2/identity";

/**
 * Auth blocking trigger — runs before the new user record is finalised.
 *
 * Creates the Firestore user document with initial fields so the client
 * can rely on it existing immediately after sign-up.
 */
export const onUserCreate = beforeUserCreated({ region: "us-central1" }, async (event) => {
  const uid = event.data?.uid;

  try {
    await admin.firestore().doc(`users/${uid}`).set({
      uid,
      testPassed: false,
    });
  } catch (error) {
    // Логируем, но не блокируем регистрацию
    console.error(`Failed to create user doc for ${uid}:`, error);
    // Решай сам: throw — блокирует регистрацию, без throw — пропускает
    throw new HttpsError("internal", "Registration failed. Try again.");
  }
});
