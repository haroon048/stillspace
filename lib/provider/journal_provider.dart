import 'package:flutter/foundation.dart';

import '../model/journal_entry.dart';
import '../services/journal_service.dart';

/// Journal entries (saved on this device only in this phase).
class JournalProvider extends ChangeNotifier {
  final JournalService _service;

  JournalProvider(this._service);

  List<JournalEntry> _entries = <JournalEntry>[];
  bool _loaded = false;

  List<JournalEntry> get entries => _entries;
  bool get loaded => _loaded;

  Future<void> load() async {
    _entries = await _service.loadEntries();
    _loaded = true;
    notifyListeners();
  }

  Future<void> addEntry({
    required String title,
    required String body,
    required String category,
  }) async {
    final entry = JournalEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim().isEmpty ? 'Untitled entry' : title.trim(),
      body: body.trim(),
      category: category,
      createdAt: DateTime.now(),
    );
    _entries = [entry, ..._entries];
    notifyListeners();
    await _service.saveEntries(_entries);
  }

  Future<void> updateEntry(JournalEntry updated) async {
    _entries = _entries.map((e) => e.id == updated.id ? updated : e).toList();
    notifyListeners();
    await _service.saveEntries(_entries);
  }

  Future<void> deleteEntry(String id) async {
    _entries = _entries.where((e) => e.id != id).toList();
    notifyListeners();
    await _service.saveEntries(_entries);
  }
}
