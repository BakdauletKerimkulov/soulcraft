import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";

const db = admin.firestore();

/**
 * Callable function — deletes all Firestore data for the calling user,
 * then deletes the Firebase Auth account.
 *
 * Call from the client before or instead of `FirebaseAuth.deleteUser()`.
 */
export const deleteAccount = onCall(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  const uid = req.auth.uid;
  const userRef = db.doc(`users/${uid}`);
  const subcollections = ["dailyTasks", "taskProgress", "sessions"];

  for (const sub of subcollections) {
    const docs = await userRef.collection(sub).listDocuments();
    if (docs.length === 0) continue;

    // Batch delete in chunks of 400 (Firestore limit is 500).
    for (let i = 0; i < docs.length; i += 400) {
      const batch = db.batch();
      for (const doc of docs.slice(i, i + 400)) {
        batch.delete(doc);
      }
      await batch.commit();
    }
  }

  await userRef.delete();
  await admin.auth().deleteUser(uid);

  console.log(`Deleted account and data for ${uid}`);
  return { success: true };
});
