import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'provider/auth_provider.dart';
import 'provider/content_provider.dart';
import 'provider/favorites_provider.dart';
import 'provider/journal_provider.dart';
import 'provider/mood_provider.dart';
import 'provider/sounds_provider.dart';
import 'routes.dart';
import 'services/analytics_service.dart';
import 'services/app_mode.dart';
import 'services/auth_service.dart';
import 'services/content_service.dart';
import 'services/favorites_service.dart';
import 'services/firebase_auth_service.dart';
import 'services/firebase_content_service.dart';
import 'services/firebase_favorites_service.dart';
import 'services/firebase_journal_service.dart';
import 'services/firebase_mood_service.dart';
import 'services/firebase_storage_service.dart';
import 'services/journal_service.dart';
import 'services/local_auth_service.dart';
import 'services/local_content_service.dart';
import 'services/local_favorites_service.dart';
import 'services/local_journal_service.dart';
import 'services/local_mood_service.dart';
import 'services/local_storage_service.dart';
import 'services/mood_service.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';
import 'view/about/about_screen.dart';
import 'view/auth/forgot_password_screen.dart';
import 'view/auth/login_screen.dart';
import 'view/auth/signup_screen.dart';
import 'view/breathing/guided_breathing_screen.dart';
import 'view/contact/contact_screen.dart';
import 'view/detox/detox_screen.dart';
import 'view/escape/virtual_escape_screen.dart';
import 'view/favorites/favorites_screen.dart';
import 'view/home/home_screen.dart';
import 'view/journal/journal_screen.dart';
import 'view/legal/legal_screen.dart';
import 'view/profile/profile_screen.dart';
import 'view/reading/reading_library_screen.dart';
import 'view/reading/story_details_screen.dart';
import 'view/reflection/daily_reflection_screen.dart';
import 'view/relaxation/relaxation_screen.dart';
import 'view/sleep/sleep_corner_screen.dart';
import 'view/sounds/nature_sounds_screen.dart';

/// Tries to start Firebase. Returns true only when real config is
/// present in lib/firebase_options.dart AND initialization succeeds.
/// Otherwise the app runs in honest local demo mode.
Future<bool> _tryInitFirebase() async {
  if (!DefaultFirebaseOptions.isConfigured) {
    AppConfig.firebaseUnavailableReason =
        'Firebase config placeholders still in lib/firebase_options.dart';
    return false;
  }
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    // App Check (web reCAPTCHA v3) only when a site key is provided.
    if (kIsWeb && DefaultFirebaseOptions.isAppCheckConfigured) {
      try {
        await FirebaseAppCheck.instance.activate(
          providerWeb: ReCaptchaV3Provider(
            DefaultFirebaseOptions.appCheckRecaptchaSiteKey,
          ),
        );
      } catch (e) {
        debugPrint('App Check activation skipped: $e');
      }
    }
    return true;
  } catch (e) {
    AppConfig.firebaseUnavailableReason = 'Firebase init failed: $e';
    debugPrint('Firebase init failed, local demo mode: $e');
    return false;
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final firebaseReady = await _tryInitFirebase();
  AppConfig.mode = firebaseReady ? AppMode.firebase : AppMode.localDemo;

  final analytics = AnalyticsService(enabled: firebaseReady);

  final AuthService authService = firebaseReady
      ? FirebaseAuthService()
      : LocalAuthService();
  final JournalService journalService = firebaseReady
      ? FirebaseJournalService()
      : LocalJournalService();
  final FavoritesService favoritesService = firebaseReady
      ? FirebaseFavoritesService()
      : LocalFavoritesService();
  final MoodService moodService = firebaseReady
      ? FirebaseMoodService()
      : LocalMoodService();
  final ContentService contentService = firebaseReady
      ? FirebaseContentService()
      : LocalContentService();
  final StorageService storageService = firebaseReady
      ? FirebaseStorageService()
      : LocalStorageService();

  final authProvider = AuthProvider(authService, analytics: analytics);
  final journalProvider = JournalProvider(journalService, analytics: analytics);
  final favoritesProvider = FavoritesProvider(
    favoritesService,
    analytics: analytics,
  );
  final moodProvider = MoodProvider(moodService, analytics: analytics);
  final contentProvider = ContentProvider(contentService);
  final soundsProvider = SoundsProvider(analytics: analytics);

  // Keep the sound engine's catalogue in sync with loaded content.
  contentProvider.addListener(() {
    soundsProvider.updateCatalogue(contentProvider.sounds);
  });

  // Reload private data whenever the signed-in user changes.
  String? lastUid;
  authProvider.addListener(() {
    final uid = authProvider.user?.uid ?? '';
    if (!authProvider.loading && uid != lastUid) {
      lastUid = uid;
      journalProvider.load();
      favoritesProvider.load();
      moodProvider.load();
    }
  });

  authProvider.load();
  contentProvider.load();

  runApp(
    StillSpaceApp(
      authProvider: authProvider,
      journalProvider: journalProvider,
      favoritesProvider: favoritesProvider,
      moodProvider: moodProvider,
      contentProvider: contentProvider,
      soundsProvider: soundsProvider,
      storageService: storageService,
      analytics: analytics,
    ),
  );
}

/// StillSpace — a little space to breathe, read and reconnect.
///
/// UI is unchanged from the frontend phase; providers now talk to
/// Firebase services when configured, local demo services otherwise.
class StillSpaceApp extends StatelessWidget {
  final AuthProvider authProvider;
  final JournalProvider journalProvider;
  final FavoritesProvider favoritesProvider;
  final MoodProvider moodProvider;
  final ContentProvider contentProvider;
  final SoundsProvider soundsProvider;
  final StorageService storageService;
  final AnalyticsService analytics;

  const StillSpaceApp({
    super.key,
    required this.authProvider,
    required this.journalProvider,
    required this.favoritesProvider,
    required this.moodProvider,
    required this.contentProvider,
    required this.soundsProvider,
    required this.storageService,
    required this.analytics,
  });

  /// Routes that need an account in Firebase mode.
  static const Set<String> _protectedRoutes = {
    AppRoutes.journal,
    AppRoutes.profile,
    AppRoutes.favorites,
  };

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider.value(value: favoritesProvider),
        ChangeNotifierProvider.value(value: journalProvider),
        ChangeNotifierProvider.value(value: moodProvider),
        ChangeNotifierProvider.value(value: contentProvider),
        ChangeNotifierProvider.value(value: soundsProvider),
        Provider<StorageService>.value(value: storageService),
        Provider<AnalyticsService>.value(value: analytics),
      ],
      child: MaterialApp(
        title: 'StillSpace — Breathe, Read, Reconnect',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppRoutes.home,
        onGenerateRoute: _onGenerateRoute,
      ),
    );
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    // Protected routes: in Firebase mode, signed-out visitors are
    // sent to Login. Local demo mode keeps the original behaviour.
    if (AppConfig.isFirebase &&
        _protectedRoutes.contains(settings.name) &&
        !authProvider.loading &&
        !authProvider.isSignedIn) {
      return MaterialPageRoute(
        settings: const RouteSettings(name: AppRoutes.login),
        builder: (_) => const LoginScreen(),
      );
    }

    final Widget page;
    switch (settings.name) {
      case AppRoutes.home:
        page = const HomeScreen();
      case AppRoutes.reading:
        page = const ReadingLibraryScreen();
      case AppRoutes.story:
        page = StoryDetailsScreen(storyId: settings.arguments as String? ?? '');
      case AppRoutes.relaxation:
        page = const RelaxationScreen();
      case AppRoutes.breathing:
        page = GuidedBreathingScreen(
          initialPatternId: settings.arguments as String?,
        );
      case AppRoutes.sounds:
        page = const NatureSoundsScreen();
      case AppRoutes.journal:
        page = const JournalScreen();
      case AppRoutes.escape:
        page = const VirtualEscapeScreen();
      case AppRoutes.reflection:
        page = const DailyReflectionScreen();
      case AppRoutes.sleep:
        page = const SleepCornerScreen();
      case AppRoutes.detox:
        page = const DetoxScreen();
      case AppRoutes.login:
        page = const LoginScreen();
      case AppRoutes.signup:
        page = const SignupScreen();
      case AppRoutes.forgotPassword:
        page = const ForgotPasswordScreen();
      case AppRoutes.profile:
        page = const ProfileScreen();
      case AppRoutes.favorites:
        page = const FavoritesScreen();
      case AppRoutes.about:
        page = const AboutScreen();
      case AppRoutes.contact:
        page = const ContactScreen();
      case AppRoutes.privacy:
        page = const PrivacyScreen();
      case AppRoutes.terms:
        page = const TermsScreen();
      default:
        page = const HomeScreen();
    }
    return MaterialPageRoute(settings: settings, builder: (_) => page);
  }
}
