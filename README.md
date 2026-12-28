# StillSpace — Flutter Web

**A little space to breathe, read and reconnect.**

StillSpace is a premium wellness platform for busy people: peaceful
reading, guided breathing, nature sounds, journaling, virtual escapes,
daily reflection, sleep experiences and digital detox — built as a
**Flutter Web** app (Dart + Provider), ready for Firebase integration
in the next phase.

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
| `/login` | Login (local demo) |
| `/signup` | Signup (local demo) |
| `/forgot-password` | Forgot Password (demo — real email comes with Firebase) |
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
  provider/            Provider state: auth, favorites, journal, sounds
  services/            Abstract service interfaces + local implementations
  widgets/             Shared UI: navbar, footer, page shell, cards, buttons
  view/<screen>/       One folder per screen, with components/ subfolder
assets/
  images/              26 real photographs + CREDITS.md
  audio/               6 playable ambient WAV loops (see its README)
  fonts/               DM Serif Display + DM Sans TTFs
web/                   Flutter Web host page
```

State management is **Provider only**. Code is kept simple and
readable: one class per file, small widgets, comments where they help.

## Honest demo behaviour (this phase)

- **Auth is a local demo.** Login/signup create a profile stored on
  this device only (`shared_preferences` → browser local storage).
  No password is stored or sent anywhere.
- **Journal, favorites and preferences** are saved on this device
  only. Clearing browser site data removes them.
- **Nature sounds genuinely play.** They are bundled WAV loops played
  with `audioplayers`, one player per sound so the mixer can layer
  them. The sleep timer really stops the audio.
- **Newsletter / contact / password reset** validate in the browser
  and clearly say that real sending starts with the Firebase phase.

## Next phase: Firebase

The seam is already built. Screens and providers only depend on three
abstract interfaces in `lib/services/`:

1. Add `firebase_core`, `firebase_auth`, `cloud_firestore` and run
   `flutterfire configure`.
2. Create `FirebaseAuthService implements AuthService`
   (FirebaseAuth email/password + profile document in Firestore).
3. Create `FirestoreJournalService implements JournalService`
   (`users/{uid}/journal/{entryId}`) and
   `FirestoreFavoritesService implements FavoritesService`.
4. In `lib/main.dart`, swap the three `Local*Service()` classes for
   the Firebase ones. Providers and screens do not change.
5. Deploy with Firebase Hosting (`firebase deploy`).

## Packages

- `provider` — state management
- `audioplayers` — nature sound playback / mixer
- `shared_preferences` — on-device persistence (local storage on web)
