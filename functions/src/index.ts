/**
 * StillSpace Cloud Functions (2nd gen).
 *
 * Deploying requires the Blaze plan — see docs/FIREBASE_SETUP.md.
 * Nothing here trusts a role sent by the client: admin is a custom
 * claim set only from trusted server code.
 */
import { initializeApp } from "firebase-admin/app";
import { getAuth } from "firebase-admin/auth";
import { FieldValue, getFirestore } from "firebase-admin/firestore";
import { beforeUserCreated } from "firebase-functions/v2/identity";
import { HttpsError, onCall } from "firebase-functions/v2/https";
import { logger } from "firebase-functions/v2";

initializeApp();

function requireAdmin(request: { auth?: { token: Record<string, unknown> } }) {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "Please log in first.");
  }
  if (request.auth.token.admin !== true) {
    throw new HttpsError(
      "permission-denied",
      "Only admins can do this.",
    );
  }
}

/**
 * Grant or revoke the admin custom claim.
 *
 * Caller must ALREADY be an admin. The very first admin is created
 * once, manually, with the Admin SDK script in tools/seed/
 * make_admin.mjs (run locally with a service-account key that is
 * never committed) — see docs/FIREBASE_SETUP.md.
 */
export const setAdminClaim = onCall(async (request) => {
  requireAdmin(request);
  const { uid, admin } = request.data as { uid?: unknown; admin?: unknown };
  if (typeof uid !== "string" || uid.length === 0) {
    throw new HttpsError("invalid-argument", "uid is required.");
  }
  if (typeof admin !== "boolean") {
    throw new HttpsError("invalid-argument", "admin must be true or false.");
  }
  const auth = getAuth();
  const user = await auth.getUser(uid);
  const claims = { ...(user.customClaims ?? {}), admin };
  await auth.setCustomUserClaims(uid, claims);
  logger.info("Admin claim updated", { uid, admin });
  return { uid, admin };
});

/** Basic content statistics for a future admin panel (admin-only). */
export const getContentStats = onCall(async (request) => {
  requireAdmin(request);
  const db = getFirestore();
  const count = async (collection: string, publishedOnly = false) => {
    let query: FirebaseFirestore.Query = db.collection(collection);
    if (publishedOnly) {
      query = query.where("published", "==", true);
    }
    const snap = await query.count().get();
    return snap.data().count;
  };
  const [users, stories, publishedStories, sounds, reflections] =
    await Promise.all([
      count("users"),
      count("stories"),
      count("stories", true),
      count("sounds", true),
      count("reflections", true),
    ]);
  return { users, stories, publishedStories, sounds, reflections };
});

/**
 * Backstop: create users/{uid} when an account is created, in case
 * the client never completes its first profile write. The client
 * also creates it (merge-safe); this only fills the gap.
 */
export const createUserProfile = beforeUserCreated(async (event) => {
  const user = event.data;
  if (!user) return;
  const db = getFirestore();
  const ref = db.collection("users").doc(user.uid);
  const existing = await ref.get();
  if (existing.exists) return;
  await ref.set({
    uid: user.uid,
    displayName: user.displayName ?? "StillSpace Friend",
    email: user.email ?? "",
    photoURL: user.photoURL ?? "",
    preferences: {
      intention: "Feel calmer every day",
      theme: "light",
      preferredCategories: [],
      soundPreferences: {},
      reminderSettings: { time: "08:00" },
    },
    notificationSettings: {},
    createdAt: FieldValue.serverTimestamp(),
    updatedAt: FieldValue.serverTimestamp(),
  });
  logger.info("Created profile document", { uid: user.uid });
});
