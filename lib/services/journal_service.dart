import '../model/journal_entry.dart';

/// Journal storage contract.
///
/// FIREBASE PHASE: implement with Firestore
/// (users/{uid}/journal/{entryId}) and swap in main.dart.
abstract class JournalService {
  Future<List<JournalEntry>> loadEntries();
  Future<void> saveEntries(List<JournalEntry> entries);
}
