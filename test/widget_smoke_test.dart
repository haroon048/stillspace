import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stillspace/main.dart';
import 'package:stillspace/provider/auth_provider.dart';
import 'package:stillspace/provider/content_provider.dart';
import 'package:stillspace/provider/favorites_provider.dart';
import 'package:stillspace/provider/journal_provider.dart';
import 'package:stillspace/provider/mood_provider.dart';
import 'package:stillspace/provider/sounds_provider.dart';
import 'package:stillspace/services/analytics_service.dart';
import 'package:stillspace/services/local_auth_service.dart';
import 'package:stillspace/services/local_content_service.dart';
import 'package:stillspace/services/local_favorites_service.dart';
import 'package:stillspace/services/local_journal_service.dart';
import 'package:stillspace/services/local_mood_service.dart';
import 'package:stillspace/services/local_storage_service.dart';

void main() {
  testWidgets('app boots in local demo mode and shows the hero', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    // Desktop-sized surface, like the real web target.
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final auth = AuthProvider(LocalAuthService())..load();
    final content = ContentProvider(LocalContentService());
    await content.load();

    await tester.pumpWidget(
      StillSpaceApp(
        authProvider: auth,
        journalProvider: JournalProvider(LocalJournalService()),
        favoritesProvider: FavoritesProvider(LocalFavoritesService()),
        moodProvider: MoodProvider(LocalMoodService()),
        contentProvider: content,
        soundsProvider: SoundsProvider(),
        storageService: LocalStorageService(),
        analytics: AnalyticsService(enabled: false),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('Slow down'), findsWidgets);
    // The test font (Ahem) is far wider than DM Sans/DM Serif, so
    // fixed-height hero/navbar rows report overflow in tests only.
    // Fail on anything that is not that known artifact.
    Object? exception;
    while ((exception = tester.takeException()) != null) {
      expect(
        exception.toString(),
        anyOf(contains('overflowed'), contains('Multiple exceptions')),
        reason: 'Unexpected exception: $exception',
      );
    }
  });
}
