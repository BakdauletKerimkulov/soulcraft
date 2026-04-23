/**
 * One-off bootstrap script to grant the `admin: true` custom claim to the
 * very first admin user.
 *
 * After this one admin exists, all subsequent admins should be granted via
 * the `grantAdmin` callable cloud function instead (safer — auditable).
 *
 * Usage:
 *   # 1. Log in with ADC (once):
 *   gcloud auth application-default login
 *
 *   # 2. Run with the target user's UID:
 *   cd functions
 *   GCLOUD_PROJECT=soulcraft-dev npx ts-node scripts/bootstrap-admin.ts <uid>
 *
 * After the script finishes, the target user must sign out and back in
 * (or call `user.getIdTokenResult(true)`) to refresh their token with the
 * new claim.
 */

import * as admin from "firebase-admin";

async function main() {
  const uid = process.argv[2];
  if (!uid) {
    console.error("Usage: ts-node scripts/bootstrap-admin.ts <uid>");
    process.exit(1);
  }

  if (!admin.apps.length) {
    admin.initializeApp();
  }

  const user = await admin.auth().getUser(uid);
  const existingClaims = user.customClaims ?? {};
  await admin.auth().setCustomUserClaims(uid, {
    ...existingClaims,
    admin: true,
  });

  console.log(`✔ Granted admin to ${user.email ?? uid}`);
  console.log("The user must sign out and back in for the claim to appear.");
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
