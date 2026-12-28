import 'package:flutter/foundation.dart';

import '../model/journal_entry.dart';
import '../services/analytics_service.dart';
import '../services/journal_service.dart';

/// Journal entries. Firebase mode: private Firestore subcollection.
/// Local demo mode: on this device only.
class JournalProvider extends ChangeNotifier {
  final JournalService _service;
  final AnalyticsService? _analytics;

  JournalProvider(this._service, {this._analytics});

  List<JournalEntry> _entries = <JournalEntry>[];
  bool _loaded = false;
  String? _error;

  List<JournalEntry> get entries => _entries;
  bool get loaded => _loaded;
  String? get error => _error;

  Future<void> load() async {
    try {
      _entries = await _service.loadEntries();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _entries = <JournalEntry>[];
    }
    _loaded = true;
    notifyListeners();
  }

  Future<void> addEntry({
    required String title,
    required String body,
    required String category,
    String mood = '',
  }) async {
    final draft = JournalEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim().isEmpty ? 'Untitled entry' : title.trim(),
      body: body.trim(),
      category: category,
      mood: mood,
      createdAt: DateTime.now(),
    );
    final saved = await _service.addEntry(draft);
    _entries = [saved, ..._entries];
    notifyListeners();
    await _analytics?.logJournalCreate(category);
  }

  Future<void> updateEntry(JournalEntry updated) async {
    final stamped = updated.copyWith(updatedAt: DateTime.now());
    await _service.updateEntry(stamped);
    _entries = _entries.map((e) => e.id == stamped.id ? stamped : e).toList();
    notifyListeners();
  }

  Future<void> deleteEntry(String id) async {
    await _service.deleteEntry(id);
    _entries = _entries.where((e) => e.id != id).toList();
    notifyListeners();
  }
}
