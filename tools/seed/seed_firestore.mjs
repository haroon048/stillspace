/**
 * Seed StillSpace public content (stories, sounds, reflections)
 * into Firestore from seed_data.json.
 *
 * Usage (from the project root):
 *   cd tools/seed && npm install
 *   GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json \
 *     node seed_firestore.mjs
 *
 * The service-account key is a SECRET: download it from Firebase
 * Console -> Project settings -> Service accounts, keep it outside
 * the repo, and never commit it. This script refuses to run
 * without the env var.
 *
 * Safe to re-run: documents are written by id with merge.
 * No-code alternative: add documents by hand in the Firestore
 * console using the fields in seed_data.json (see
 * docs/FIREBASE_SETUP.md).
 */
import { readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { initializeApp, applicationDefault } from "firebase-admin/app";
import { getFirestore, Timestamp } from "firebase-admin/firestore";

if (!process.env.GOOGLE_APPLICATION_CREDENTIALS) {
  console.error(
    "Set GOOGLE_APPLICATION_CREDENTIALS to your service-account JSON path first.",
  );
  process.exit(1);
}

initializeApp({ credential: applicationDefault() });
const db = getFirestore();

const here = dirname(fileURLToPath(import.meta.url));
const seed = JSON.parse(readFileSync(join(here, "seed_data.json"), "utf8"));

function withTimestamps(doc) {
  const out = { ...doc };
  delete out.id;
  for (const field of ["createdAt", "updatedAt"]) {
    if (typeof out[field] === "string") {
      out[field] = Timestamp.fromDate(new Date(out[field]));
    }
  }
  return out;
}

for (const collection of ["stories", "sounds", "reflections"]) {
  const docs = seed[collection] ?? [];
  const batch = db.batch();
  for (const doc of docs) {
    batch.set(db.collection(collection).doc(doc.id), withTimestamps(doc), {
      merge: true,
    });
  }
  await batch.commit();
  console.log(`Seeded ${docs.length} documents into ${collection}`);
}
console.log("Done. Refresh the app — sample-content labels should disappear.");
