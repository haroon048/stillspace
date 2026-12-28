/**
 * One-time bootstrap: grant the admin custom claim to the FIRST
 * admin. After that, admins use the setAdminClaim Cloud Function.
 *
 * Usage:
 *   cd tools/seed && npm install
 *   GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json \
 *     node make_admin.mjs <user-uid>
 *
 * Find the uid in Firebase Console -> Authentication -> Users.
 * The user must sign out and back in for the claim to take effect.
 * Never commit the service-account key.
 */
import { initializeApp, applicationDefault } from "firebase-admin/app";
import { getAuth } from "firebase-admin/auth";

const uid = process.argv[2];
if (!uid) {
  console.error("Usage: node make_admin.mjs <user-uid>");
  process.exit(1);
}
if (!process.env.GOOGLE_APPLICATION_CREDENTIALS) {
  console.error(
    "Set GOOGLE_APPLICATION_CREDENTIALS to your service-account JSON path first.",
  );
  process.exit(1);
}

initializeApp({ credential: applicationDefault() });
const auth = getAuth();
const user = await auth.getUser(uid);
await auth.setCustomUserClaims(uid, {
  ...(user.customClaims ?? {}),
  admin: true,
});
console.log(`Admin claim granted to ${user.email ?? uid}.`);
console.log("Ask them to sign out and back in, then the claim is active.");
