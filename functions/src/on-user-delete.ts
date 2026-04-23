import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";

const db = admin.firestore();

/**
 * Callable function — deletes all Firestore data for the calling user,
 * then deletes the Firebase Auth account.
 *
 * Uses `recursiveDelete` which handles subcollections of any depth
 * and respects the 500-write batch limit internally.
 */
export const deleteAccount = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  const uid = req.auth.uid;
  const userRef = db.doc(`users/${uid}`);

  console.log(`Deleting account for ${uid}`);

  try {
    await db.recursiveDelete(userRef);
  } catch (e) {
    console.error(`recursiveDelete failed for ${uid}`, e);
    throw new HttpsError("internal", "Failed to delete user data, try again");
  }

  try {
    await admin.auth().deleteUser(uid);
  } catch (e) {
    console.error(`auth deleteUser failed for ${uid}`, e);
    throw new HttpsError(
      "internal",
      "User data deleted but account removal failed. Contact support."
    );
  }

  console.log(`Successfully deleted account for ${uid}`);
  return { success: true };
});
