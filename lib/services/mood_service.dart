import '../model/mood_entry.dart';

/// Mood check-in contract. Firebase mode: users/{uid}/moodEntries
/// (private). Local demo mode: on-device storage.
abstract class MoodService {
  Future<List<MoodEntry>> loadEntries();
  Future<MoodEntry> addEntry(MoodEntry entry);
  Future<void> deleteEntry(String id);
}
