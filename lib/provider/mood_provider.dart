import 'package:flutter/foundation.dart';

import '../model/mood_entry.dart';
import '../services/analytics_service.dart';
import '../services/mood_service.dart';

/// Mood check-in history (private to the user).
class MoodProvider extends ChangeNotifier {
  final MoodService _service;
  final AnalyticsService? _analytics;

  MoodProvider(this._service, {this._analytics});

  List<MoodEntry> _entries = <MoodEntry>[];
  bool _loaded = false;
  String? _error;

  List<MoodEntry> get entries => _entries;
  bool get loaded => _loaded;
  String? get error => _error;

  Future<void> load() async {
    try {
      _entries = await _service.loadEntries();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _entries = <MoodEntry>[];
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> addCheckin(String mood, {String note = ''}) async {
    final draft = MoodEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      mood: mood,
      note: note.trim(),
      createdAt: DateTime.now(),
    );
    final saved = await _service.addEntry(draft);
    _entries = [saved, ..._entries];
    notifyListeners();
    // Only the mood key is logged — never the private note.
    await _analytics?.logMoodCheckin(mood);
  }

  Future<void> deleteEntry(String id) async {
    await _service.deleteEntry(id);
    _entries = _entries.where((e) => e.id != id).toList();
    notifyListeners();
  }
}
