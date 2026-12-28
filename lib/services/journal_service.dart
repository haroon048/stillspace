import '../model/journal_entry.dart';

/// Journal contract. Firebase mode: users/{uid}/journalEntries.
/// Local demo mode: on-device storage.
abstract class JournalService {
  Future<List<JournalEntry>> loadEntries();
  Future<JournalEntry> addEntry(JournalEntry entry);
  Future<void> updateEntry(JournalEntry entry);
  Future<void> deleteEntry(String id);
}
