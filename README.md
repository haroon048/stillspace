# StillSpace — Flutter Web

**A little space to breathe, read and reconnect.**

StillSpace is a premium wellness platform for busy people: peaceful
reading, guided breathing, nature sounds, journaling, virtual escapes,
daily reflection, sleep experiences and digital detox — built as a
**Flutter Web** app (Dart + Provider) with a complete Firebase
backend wired in (Auth, Firestore, Storage, Analytics, App Check,
security rules, Cloud Functions). Until real Firebase config is
pasted into `lib/firebase_options.dart`, it runs in honest local
demo mode — see **docs/FIREBASE_SETUP.md**.

Design: Cream `#F7F5EF`, Soft Sage `#DCE6D8`, Forest Green `#496653`,
Deep Green `#263B31`, Warm Sand `#D9C6A5`. Headings in DM Serif
Display, body in DM Sans (both bundled in `assets/fonts/`, so the app
works offline). All imagery is professional real photography
(Unsplash — see `assets/images/CREDITS.md`).

## Run it

```bash
flutter pub get
flutter run -d chrome        # development
flutter build web --release  # production build -> build/web
```

The production output in `build/web` can be hosted on any static host
(Firebase Hosting, Netlify, GitHub Pages, …). Routing uses Flutter
Web's default hash URL strategy (URLs look like `/#/reading`), so no
server rewrites are needed. To use clean URLs later, add
`usePathUrlStrategy()` from `package:flutter_web_plugins` in
`main()` and configure your host to rewrite all paths to `index.html`.

## The 20 screens

| Route | Screen |
| --- | --- |
| `/` | Home — hero, mood check-in, featured experiences, previews, quote, newsletter |
| `/reading` | Peaceful Reading Library — search, categories, featured story |
| `/story` | Story Details — full text, font-size controls, related stories |
| `/relaxation` | Relaxation Exercises — breathing, box breathing, mindfulness, 5-min reset |
| `/breathing` | Guided Breathing — animated circle (box 4-4-4-4 / calm 4-4-6 / 4-7-8), start/pause/reset, cycle counter, session timer |
| `/sounds` | Nature Sounds — real playable audio, layering mixer, master volume, favorites |
| `/journal` | My Quiet Journal — Gratitude / Let It Go / Letters to Myself / Daily, search, edit, delete |
| `/escape` | Virtual Escape — full-screen immersive scenes with ambient sound |
| `/reflection` | Daily Reflection — thought, affirmation, prompts, save + copy |
| `/sleep` | Sleep Corner — dark theme, bedtime stories, sleep sounds, sleep timer, night breathing, dim mode |
| `/detox` | Digital Detox & Focus — focus timer, screen-free breaks, mindful walking |
| `/login` | Login (email/password + Google) |
| `/signup` | Signup (email/password + Google) |
| `/forgot-password` | Forgot Password (real reset email via Firebase) |
| `/profile` | User Profile — editable preferences, saved-items summary, sign out |
| `/favorites` | Favorites — stories / sounds / reflections tabs |
| `/about` | About Us |
| `/contact` | Contact Us — form + FAQ |
| `/privacy` | Privacy Policy |
| `/terms` | Terms & Conditions |

## Folder structure

```
lib/
  main.dart            App entry, providers, route table (onGenerateRoute)
  routes.dart          All route names in one place
  theme/               app_colors.dart, app_theme.dart (fonts + Material theme)
  model/               Plain Dart model classes (Story, JournalEntry, …)
  data/                mock_data.dart (stories, sounds, exercises…),
                       app_images.dart (photo paths), legal_data.dart
  provider/            Provider state: auth, content, favorites,
                       journal, mood, sounds
  services/            Abstract interfaces + Firebase implementations
                       + local demo implementations + analytics
  firebase_options.dart  THE one place for Firebase config
  widgets/             Shared UI: navbar, footer, page shell, cards, buttons
  view/<screen>/       One folder per screen, with components/ subfolder
assets/
  images/              26 real photographs + CREDITS.md
  audio/               6 playable ambient WAV loops (see its README)
  fonts/               DM Serif Display + DM Sans TTFs
web/                   Flutter Web host page
firestore.rules        Production security rules (owner-only private
                       data, published-only public reads, admin writes)
storage.rules          Storage rules (owner profile photos, admin media)
firestore.indexes.json Composite indexes for content queries
firebase.json          Rules/hosting/functions/emulator wiring
functions/             Cloud Functions (TypeScript): setAdminClaim,
                       getContentStats, createUserProfile
tools/seed/            seed_data.json + seed/admin scripts
tools/rules-tests/     Emulator security-rules tests
docs/FIREBASE_SETUP.md Full setup, data model, deployment guide
test/                  Model/validator unit tests + widget smoke test
```

State management is **Provider only**. Code is kept simple and
readable: one class per file, small widgets, comments where they help.

## Firebase backend

Implemented and ready; activation is config-only:

- **Auth**: email/password signup/login/logout, password reset,
  Google Sign-In (web popup), auth-state stream, protected routes
  (journal/profile/favorites redirect to Login when signed out),
  Firestore profile document created on first sign-in.
- **Firestore**: `users/{uid}` profile + preferences; private
  subcollections `journalEntries`, `moodEntries`, `favorites`
  (owner-only rules); public `stories`, `sounds`, `reflections`
  (published-only reads, admin-only writes, category filter,
  search, slug lookup, pagination in the service API).
- **Storage**: profile photo upload (image, ≤5 MB), admin media
  folders for story covers / sound audio / escape images, graceful
  failure when Storage is unavailable.
- **Admin**: `admin: true` custom claim enforced in rules;
  `setAdminClaim` + `getContentStats` Cloud Functions; first-admin
  bootstrap script. No admin UI yet (by design).
- **Analytics**: login/sign_up/story_open/sound_play/
  journal_create/mood_checkin/favorite_add — never private data.
- **App Check**: reCAPTCHA v3 activation when a site key is set.

**To go live:** follow `docs/FIREBASE_SETUP.md` — create the
project, enable Email/Password + Google auth, create Firestore in
production mode, paste the web config into
`lib/firebase_options.dart` (or run `flutterfire configure`),
deploy rules/indexes, seed content. Note: **Storage and Cloud
Functions require the Blaze plan** (billing approval needed);
Auth/Firestore/Hosting work on the free Spark plan.

## Honest behaviour in local demo mode

With placeholder config the app still runs fully, labelled as
local demo mode in the UI:

- Auth is an on-device profile only; no password stored or sent.
- Journal, favorites, mood check-ins and preferences stay on this
  device (`shared_preferences` → browser local storage).
- Stories/sounds/reflections are bundled sample content, labelled
  as sample where they appear.
- Nature sounds genuinely play (bundled WAV loops, layering
  mixer, working sleep timer). In Firebase mode, sounds with a
  Storage `audioUrl` stream from there, with bundled fallback.
- Newsletter/contact forms validate in-browser and say honestly
  that real sending is not connected.

## Packages

- `provider` — state management (only state solution used)
- `firebase_core`, `firebase_auth`, `cloud_firestore`,
  `firebase_storage`, `firebase_analytics`, `firebase_app_check`
- `audioplayers` — nature sound playback / mixer
- `shared_preferences` — local demo persistence
- `image_picker` — profile photo selection
