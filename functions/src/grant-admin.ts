import { onCall, HttpsError } from "firebase-functions/https";
import * as admin from "firebase-admin";

interface GrantAdminRequest {
  uid: string;
  admin: boolean;
}

/**
 * Grant or revoke the `admin` custom claim on a user.
 *
 * Callable only by an existing admin — bootstrap the first admin manually
 * via the Firebase CLI or Admin SDK script (see docs/admin-bootstrap.md).
 *
 * After calling this, the target user must refresh their ID token
 * (sign out + in, or call `getIdTokenResult(true)`) for the claim to
 * become visible.
 */
export const grantAdmin = onCall<GrantAdminRequest>(async (req) => {
  if (!req.auth) {
    throw new HttpsError("unauthenticated", "Login required");
  }
  if (req.auth.token.admin !== true) {
    throw new HttpsError(
      "permission-denied",
      "Only admins can grant admin"
    );
  }

  const { uid, admin: grant } = req.data;
  if (!uid || typeof grant !== "boolean") {
    throw new HttpsError(
      "invalid-argument",
      "uid (string) and admin (bool) are required"
    );
  }

  const existing = await admin.auth().getUser(uid).catch(() => null);
  if (!existing) {
    throw new HttpsError("not-found", `User ${uid} not found`);
  }

  // Preserve other custom claims, overwrite only `admin`.
  const nextClaims = {
    ...(existing.customClaims ?? {}),
    admin: grant,
  };
  await admin.auth().setCustomUserClaims(uid, nextClaims);

  return {
    uid,
    admin: grant,
    message: grant
      ? "Admin granted — target must re-login to see claim"
      : "Admin revoked",
  };
});
