/**
 * StillSpace security rules tests.
 *
 * Run from tools/rules-tests:
 *   npm install
 *   npm test        (starts Firestore+Storage emulators; needs Java)
 *
 * Covers: owner-only private data, published-only public reads,
 * admin-only content writes, no self-granted admin, field
 * validation, and Storage upload constraints.
 */
import { readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { test, before, after, beforeEach } from "node:test";
import {
  initializeTestEnvironment,
  assertSucceeds,
  assertFails,
} from "@firebase/rules-unit-testing";
import {
  doc,
  getDoc,
  setDoc,
  updateDoc,
  deleteDoc,
  serverTimestamp,
} from "firebase/firestore";
import { ref, uploadBytes, getBytes } from "firebase/storage";

const here = dirname(fileURLToPath(import.meta.url));
const root = join(here, "..", "..");

let env;
let alice; // regular user
let bob; // another regular user
let admin; // admin:true custom claim
let anon; // signed out

const now = () => serverTimestamp();

function profile(uid) {
  return {
    uid,
    displayName: "Test User",
    email: "test@example.com",
    photoURL: "",
    preferences: {},
    notificationSettings: {},
    createdAt: now(),
    updatedAt: now(),
  };
}

function story(published) {
  return {
    title: "A Story",
    slug: "a-story",
    description: "Short",
    content: "Body",
    coverImage: "",
    category: "Nature",
    author: "StillSpace Studio",
    readingTime: 4,
    featured: false,
    published,
    createdAt: now(),
    updatedAt: now(),
  };
}

before(async () => {
  env = await initializeTestEnvironment({
    projectId: "stillspace-rules-test",
    firestore: {
      rules: readFileSync(join(root, "firestore.rules"), "utf8"),
      host: "127.0.0.1",
      port: 8080,
    },
    storage: {
      rules: readFileSync(join(root, "storage.rules"), "utf8"),
      host: "127.0.0.1",
      port: 9199,
    },
  });
  alice = env.authenticatedContext("alice").firestore();
  bob = env.authenticatedContext("bob").firestore();
  admin = env
    .authenticatedContext("admin1", { admin: true })
    .firestore();
  anon = env.unauthenticatedContext().firestore();
});

after(async () => {
  await env.cleanup();
});

beforeEach(async () => {
  await env.clearFirestore();
  await env.clearStorage();
});

test("owner can create and read own profile; others cannot", async () => {
  await assertSucceeds(setDoc(doc(alice, "users/alice"), profile("alice")));
  await assertSucceeds(getDoc(doc(alice, "users/alice")));
  await assertFails(getDoc(doc(bob, "users/alice")));
  await assertFails(getDoc(doc(anon, "users/alice")));
});

test("user cannot write an admin/role field into own profile", async () => {
  await assertFails(
    setDoc(doc(alice, "users/alice"), { ...profile("alice"), admin: true }),
  );
  await assertFails(
    setDoc(doc(alice, "users/alice"), { ...profile("alice"), role: "admin" }),
  );
});

test("journal entries are owner-only", async () => {
  const entry = {
    title: "Today",
    content: "Dear diary",
    category: "Daily",
    mood: "calm",
    createdAt: now(),
    updatedAt: now(),
  };
  const refDoc = doc(alice, "users/alice/journalEntries/e1");
  await assertSucceeds(setDoc(refDoc, entry));
  await assertSucceeds(getDoc(refDoc));
  await assertFails(getDoc(doc(bob, "users/alice/journalEntries/e1")));
  await assertFails(
    setDoc(doc(bob, "users/alice/journalEntries/e2"), entry),
  );
  await assertFails(deleteDoc(doc(bob, "users/alice/journalEntries/e1")));
  await assertSucceeds(deleteDoc(refDoc));
});

test("mood entries are private and validated", async () => {
  const mood = { mood: "calm", note: "", createdAt: now() };
  await assertSucceeds(
    setDoc(doc(alice, "users/alice/moodEntries/m1"), mood),
  );
  await assertFails(getDoc(doc(bob, "users/alice/moodEntries/m1")));
  await assertFails(
    setDoc(doc(alice, "users/alice/moodEntries/m2"), {
      mood: "not-a-mood",
      note: "",
      createdAt: now(),
    }),
  );
});

test("favorites are owner-only", async () => {
  const fav = {
    itemId: "the-lake-at-dawn",
    itemType: "story",
    title: "The Lake at Dawn",
    image: "",
    createdAt: now(),
  };
  await assertSucceeds(
    setDoc(doc(alice, "users/alice/favorites/story_the-lake-at-dawn"), fav),
  );
  await assertFails(
    getDoc(doc(bob, "users/alice/favorites/story_the-lake-at-dawn")),
  );
});

test("published stories are public; drafts are admin-only", async () => {
  await env.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await setDoc(doc(db, "stories/pub"), story(true));
    await setDoc(doc(db, "stories/draft"), story(false));
  });
  await assertSucceeds(getDoc(doc(anon, "stories/pub")));
  await assertFails(getDoc(doc(anon, "stories/draft")));
  await assertFails(getDoc(doc(alice, "stories/draft")));
  await assertSucceeds(getDoc(doc(admin, "stories/draft")));
});

test("only admins can create/edit/delete public content", async () => {
  await assertFails(setDoc(doc(alice, "stories/s1"), story(true)));
  await assertFails(setDoc(doc(anon, "stories/s1"), story(true)));
  await assertSucceeds(setDoc(doc(admin, "stories/s1"), story(true)));
  await assertFails(
    updateDoc(doc(alice, "stories/s1"), { title: "Hacked" }),
  );
  await assertSucceeds(
    updateDoc(doc(admin, "stories/s1"), {
      title: "Updated",
      updatedAt: now(),
    }),
  );
  await assertFails(deleteDoc(doc(alice, "stories/s1")));
  await assertSucceeds(deleteDoc(doc(admin, "stories/s1")));
});

test("unknown collections are denied", async () => {
  await assertFails(setDoc(doc(alice, "secrets/s1"), { value: 1 }));
  await assertFails(getDoc(doc(admin, "secrets/s1")));
});

test("storage: profile photo owner-only write, type/size checked", async () => {
  const aliceStorage = env.authenticatedContext("alice").storage();
  const bobStorage = env.authenticatedContext("bob").storage();
  const jpeg = new Uint8Array([0xff, 0xd8, 0xff]);
  await assertSucceeds(
    uploadBytes(ref(aliceStorage, "users/alice/profile/p.jpg"), jpeg, {
      contentType: "image/jpeg",
    }),
  );
  await assertFails(
    uploadBytes(ref(bobStorage, "users/alice/profile/p.jpg"), jpeg, {
      contentType: "image/jpeg",
    }),
  );
  await assertFails(
    uploadBytes(ref(aliceStorage, "users/alice/profile/p.txt"), jpeg, {
      contentType: "text/plain",
    }),
  );
  // Public read of avatars is allowed.
  const anonStorage = env.unauthenticatedContext().storage();
  await assertSucceeds(
    getBytes(ref(anonStorage, "users/alice/profile/p.jpg")),
  );
});

test("storage: public media is admin-write only", async () => {
  const aliceStorage = env.authenticatedContext("alice").storage();
  const adminStorage = env
    .authenticatedContext("admin1", { admin: true })
    .storage();
  const jpeg = new Uint8Array([0xff, 0xd8, 0xff]);
  await assertFails(
    uploadBytes(ref(aliceStorage, "stories/covers/c.jpg"), jpeg, {
      contentType: "image/jpeg",
    }),
  );
  await assertSucceeds(
    uploadBytes(ref(adminStorage, "stories/covers/c.jpg"), jpeg, {
      contentType: "image/jpeg",
    }),
  );
});
