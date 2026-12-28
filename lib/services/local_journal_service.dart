import 'package:shared_preferences/shared_preferences.dart';

import '../model/journal_entry.dart';
import 'journal_service.dart';

/// Saves journal entries on this device only (browser local storage
/// on web). Nothing is uploaded anywhere in this phase.
class LocalJournalService implements JournalService {
  static const String _key = 'stillspace.journal.entries';

  @override
  Future<List<JournalEntry>> loadEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? <String>[];
    final entries = raw.map(JournalEntry.fromJson).toList();
    entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return entries;
  }

  @override
  Future<void> saveEntries(List<JournalEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, entries.map((e) => e.toJson()).toList());
  }
}
