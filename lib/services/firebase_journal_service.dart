import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/journal_entry.dart';
import 'auth_errors.dart';
import 'journal_service.dart';

/// Journal entries in Firestore at users/{uid}/journalEntries.
/// Security rules restrict every operation to the owner.
class FirebaseJournalService implements JournalService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  FirebaseJournalService({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _firestore = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _entries() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw const AppException(
        'Please log in to use your journal. Your entries are private '
        'to your account.',
      );
    }
    return _firestore.collection('users').doc(uid).collection('journalEntries');
  }

  @override
  Future<List<JournalEntry>> loadEntries() async {
    if (_auth.currentUser == null) return const [];
    try {
      final snapshot = await _entries()
          .orderBy('createdAt', descending: true)
          .limit(200)
          .get();
      return snapshot.docs
          .map((doc) => JournalEntry.fromMap(doc.data(), id: doc.id))
          .toList();
    } on FirebaseException {
      throw const AppException(
        'Could not load your journal. Please check your connection.',
      );
    }
  }

  @override
  Future<JournalEntry> addEntry(JournalEntry entry) async {
    try {
      final doc = await _entries().add({
        ...entry.toFirestoreMap(),
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      return JournalEntry(
        id: doc.id,
        title: entry.title,
        body: entry.body,
        category: entry.category,
        mood: entry.mood,
        createdAt: entry.createdAt,
        updatedAt: DateTime.now(),
      );
    } on FirebaseException {
      throw const AppException(
        'Could not save your entry. Please check your connection.',
      );
    }
  }

  @override
  Future<void> updateEntry(JournalEntry entry) async {
    try {
      await _entries().doc(entry.id).update({
        ...entry.toFirestoreMap(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } on FirebaseException {
      throw const AppException(
        'Could not update your entry. Please check your connection.',
      );
    }
  }

  @override
  Future<void> deleteEntry(String id) async {
    try {
      await _entries().doc(id).delete();
    } on FirebaseException {
      throw const AppException(
        'Could not delete your entry. Please check your connection.',
      );
    }
  }
}
