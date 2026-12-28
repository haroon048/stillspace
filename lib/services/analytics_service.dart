import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

/// Thin wrapper over Firebase Analytics. No private data is ever
/// logged (no emails, journal text, mood notes…). No-op in local
/// demo mode or if Analytics is unavailable.
class AnalyticsService {
  final bool _enabled;
  FirebaseAnalytics? _analytics;

  AnalyticsService({required this._enabled}) {
    if (_enabled) {
      try {
        _analytics = FirebaseAnalytics.instance;
      } catch (e) {
        debugPrint('Analytics unavailable: $e');
        _analytics = null;
      }
    }
  }

  Future<void> _log(String name, [Map<String, Object>? parameters]) async {
    final analytics = _analytics;
    if (!_enabled || analytics == null) return;
    try {
      await analytics.logEvent(name: name, parameters: parameters);
    } catch (e) {
      debugPrint('Analytics event failed ($name): $e');
    }
  }

  Future<void> logLogin(String method) => _log('login', {'method': method});
  Future<void> logSignUp(String method) => _log('sign_up', {'method': method});
  Future<void> logStoryOpen(String storyId, String category) =>
      _log('story_open', {'story_id': storyId, 'category': category});
  Future<void> logSoundPlay(String soundId) =>
      _log('sound_play', {'sound_id': soundId});
  Future<void> logJournalCreate(String category) =>
      _log('journal_create', {'category': category});
  Future<void> logMoodCheckin(String mood) =>
      _log('mood_checkin', {'mood': mood});
  Future<void> logFavoriteAdd(String itemType) =>
      _log('favorite_add', {'item_type': itemType});
}
