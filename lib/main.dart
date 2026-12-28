import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'provider/auth_provider.dart';
import 'provider/favorites_provider.dart';
import 'provider/journal_provider.dart';
import 'provider/sounds_provider.dart';
import 'routes.dart';
import 'services/local_auth_service.dart';
import 'services/local_favorites_service.dart';
import 'services/local_journal_service.dart';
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

void main() {
  runApp(const StillSpaceApp());
}

/// StillSpace — a little space to breathe, read and reconnect.
///
/// Frontend-only phase: auth/journal/favorites use local services
/// (on-device storage). In the Firebase phase, swap the three
/// Local*Service classes below for Firebase implementations —
/// providers and screens stay exactly the same.
class StillSpaceApp extends StatelessWidget {
  const StillSpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(LocalAuthService())..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(LocalFavoritesService())..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => JournalProvider(LocalJournalService())..load(),
        ),
        ChangeNotifierProvider(create: (_) => SoundsProvider()),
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
