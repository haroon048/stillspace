# StillSpace — Firebase Setup & Backend Guide

The app is fully wired for Firebase. Until real config values are
pasted into `lib/firebase_options.dart`, it runs in **local demo
mode** (on-device storage, honest labels in the UI). Once configured,
the same UI talks to Firebase Auth, Firestore, Storage and
Analytics — no screen changes needed.

## Cost note (read first)

| Service | Free (Spark) | Notes |
| --- | --- | --- |
| Authentication | Yes | Email/password + Google, generous limits |
| Cloud Firestore | Yes | Free quota; fine for launch/testing |
| Analytics | Yes | |
| App Check | Yes | reCAPTCHA v3 |
| Firebase Hosting | Yes | Free tier, then pay-as-you-go |
| **Cloud Storage** | **No — Blaze required** | Billing account (card) required to enable; usage itself has a free allowance inside Blaze |
| **Cloud Functions** | **No — Blaze required** | Same billing account; small usage is typically within free allowances |

Do **not** upgrade to Blaze without the project owner's explicit
approval. Auth + Firestore + Hosting work fully on Spark; profile
photo upload and the admin functions stay gracefully unavailable
until Blaze is approved.

## 1. Create the Firebase project

1. Go to <https://console.firebase.google.com> → **Add project**
   (name e.g. `stillspace`). Google Analytics: enable it if you
   want Analytics events.
2. **Authentication** → Get started → enable **Email/Password** and
   **Google** sign-in providers. Add your hosting domain under
   Authentication → Settings → Authorized domains (localhost is
   already allowed for development).
3. **Firestore Database** → Create database → **Production mode**
   (never test mode) → pick a region close to your users.
4. **Storage** → Get started (requires Blaze — see cost note).
   Skip until billing is approved; the app degrades gracefully.
5. **App Check** (optional, recommended before public launch):
   register the web app with reCAPTCHA v3, then paste the site key
   into `DefaultFirebaseOptions.appCheckRecaptchaSiteKey` in
   `lib/firebase_options.dart`. Enforce App Check for Firestore /
   Storage only after confirming tokens flow in the console.

## 2. Connect the app (one place)

Option A — FlutterFire CLI (recommended):

```bash
dart pub global activate flutterfire_cli
flutterfire configure   # select the project, web platform
```

This regenerates `lib/firebase_options.dart` with real values.
Afterwards, re-add the `appCheckRecaptchaSiteKey` constant if the
CLI overwrote it (the app reads it from that file).

Option B — manual: Project settings → Your apps → Add app → Web.
Copy `apiKey`, `appId`, `messagingSenderId`, `projectId`,
`authDomain`, `storageBucket`, `measurementId` into the `web`
options in `lib/firebase_options.dart`, replacing every
`REPLACE_WITH_REAL_VALUE`. The web apiKey is an identifier, not a
secret — security comes from the rules below.

Then fully stop and re-run the app (config is read at startup):

```bash
flutter pub get
flutter run -d chrome
```

The demo-mode labels disappear and Login/Signup/Google, journal,
favorites, mood history and profile sync become real.

## 3. Deploy security rules + indexes

```bash
npm install -g firebase-tools
firebase login
cp .firebaserc.example .firebaserc   # put your project id inside
firebase deploy --only firestore:rules,firestore:indexes,storage
```

(Storage rules deploy needs Storage enabled = Blaze. On Spark,
deploy `--only firestore:rules,firestore:indexes`.)

## 4. Seed public content

Stories/sounds/reflections collections start empty; the app then
shows bundled **sample content** (labelled in the UI). To publish
the real content:

```bash
cd tools/seed
npm install
# Download a service-account key: Project settings -> Service
# accounts -> Generate new private key. Keep it OUTSIDE the repo.
GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json \
  node seed_firestore.mjs
```

No-code alternative: in the Firestore console, create collections
`stories`, `sounds`, `reflections` and add documents using the
fields in `tools/seed/seed_data.json` (set `published: true`,
timestamps as Timestamp type). Slower, but no key needed.

Sound audio: seeded `sounds` documents have empty `audioUrl`, so the
app plays the bundled WAV loops. To serve audio from Storage
(Blaze), upload files to `sounds/audio/` and set each document's
`audioUrl` to its download URL. Same idea for story `coverImage`
(upload to `stories/covers/`).

## 5. First admin

Admin = custom claim `admin: true`, set only from trusted server
code. Clients can never grant it (no writable role field exists;
rules check `request.auth.token.admin`).

1. Sign up in the app with the owner's email.
2. Firebase Console → Authentication → copy that user's UID.
3. Bootstrap once, locally:

```bash
cd tools/seed
GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json \
  node make_admin.mjs <uid>
```

4. Sign out/in in the app so the claim lands in the ID token.
   Afterwards, admins can grant/revoke others via the
   `setAdminClaim` Cloud Function, and read `getContentStats`.
   There is intentionally no admin UI yet — manage content in the
   Firestore console or build a panel against this architecture.

## 6. Cloud Functions (Blaze)

```bash
cd functions && npm install && npm run build
firebase deploy --only functions
```

Functions: `setAdminClaim` (admin-only), `getContentStats`
(admin-only counts), `createUserProfile` (auth trigger backstop
that creates `users/{uid}`).

## 7. Hosting / deployment

```bash
flutter build web --release
firebase deploy --only hosting
```

`firebase.json` already points hosting at `build/web` with SPA
rewrites and cache headers.

## 8. Emulators (local testing)

```bash
firebase emulators:start
```

Ports are configured in `firebase.json` (Auth 9099, Firestore 8080,
Storage 9199, Functions 5001, Hosting 5000, UI 4000). Rules tests:

```bash
cd tools/rules-tests
npm install
npm test   # needs Java for the Firestore emulator
```

## Data model

### `users/{uid}` (owner read/write; admin read)
`uid`, `displayName`, `email`, `photoURL`, `createdAt`,
`updatedAt`, `preferences` {`intention`, `theme`,
`preferredCategories`, `soundPreferences`, `reminderSettings{time}`},
`notificationSettings`. `uid`/`createdAt` immutable; no role field.

### `users/{uid}/journalEntries/{id}` (owner only)
`title`, `content`, `category`
(Gratitude/Let It Go/Letters to Myself/Daily/Reflection), `mood`,
`createdAt`, `updatedAt`.

### `users/{uid}/moodEntries/{id}` (owner only, append-only)
`mood` (stressed/tired/anxious/sad/calm/focused), `note`,
`createdAt`.

### `users/{uid}/favorites/{id}` (owner only)
`itemId`, `itemType` (story/sound/reflection), `title`, `image`,
`createdAt`. Document id is `{itemType}_{itemId}` (hashed for
reflections).

### `stories/{id}` (public read when published; admin write)
`title`, `slug`, `description`, `content` (paragraphs separated by
blank lines), `coverImage`, `category`, `author`, `readingTime`,
`featured`, `published`, `createdAt`, `updatedAt`.

### `sounds/{id}` (public read when published; admin write)
`title`, `description`, `category`, `imageUrl`, `audioUrl`,
`duration` (seconds), `published`, `createdAt`.

### `reflections/{id}` (public read when published; admin write)
`thought`, `affirmation`, `gratitudePrompt`, `question`,
`category`, `published`, `createdAt`.

## Storage layout

```
users/{uid}/profile/{timestamp}_{file}   owner write, image <=5MB
stories/covers/{timestamp}_{file}        admin write, public read
sounds/audio/{timestamp}_{file}          admin write, public read, <=25MB
escape/images/{timestamp}_{file}         admin write, public read
```

Private journal/mood content is never stored in Storage.

## Security summary

- `firestore.rules`: owner-only private data with field/type/size
  validation; published-only public reads; admin-claim-only content
  writes; default deny. No test-mode rules anywhere.
- `storage.rules`: owner-only profile uploads (image, ≤5 MB),
  admin-only public media, default deny.
- Analytics events (`login`, `sign_up`, `story_open`, `sound_play`,
  `journal_create`, `mood_checkin`, `favorite_add`) never include
  emails, journal text or mood notes.
- Service-account keys are never committed; `.gitignore` blocks
  common key file names. The web `apiKey` in
  `lib/firebase_options.dart` is a public identifier.
