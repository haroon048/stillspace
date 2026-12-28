import 'package:shared_preferences/shared_preferences.dart';

import '../model/mood_entry.dart';
import 'mood_service.dart';

/// Mood check-ins on this device only (local demo mode).
class LocalMoodService implements MoodService {
  static const String _key = 'stillspace.mood.entries';

  @override
  Future<List<MoodEntry>> loadEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? <String>[];
    final entries = raw.map(MoodEntry.fromJson).toList();
    entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return entries;
  }

  Future<void> _saveAll(List<MoodEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, entries.map((e) => e.toJson()).toList());
  }

  @override
  Future<MoodEntry> addEntry(MoodEntry entry) async {
    final entries = await loadEntries();
    await _saveAll([entry, ...entries]);
    return entry;
  }

  @override
  Future<void> deleteEntry(String id) async {
    final entries = await loadEntries();
    await _saveAll(entries.where((e) => e.id != id).toList());
  }
}
