import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/mood_entry.dart';
import 'auth_errors.dart';
import 'mood_service.dart';

/// Mood check-ins in Firestore at users/{uid}/moodEntries.
/// Private to the owner; never used for analytics beyond the mood key.
class FirebaseMoodService implements MoodService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  FirebaseMoodService({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _firestore = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _entries() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw const AppException('Please log in to save mood check-ins.');
    }
    return _firestore.collection('users').doc(uid).collection('moodEntries');
  }

  @override
  Future<List<MoodEntry>> loadEntries() async {
    if (_auth.currentUser == null) return const [];
    try {
      final snapshot = await _entries()
          .orderBy('createdAt', descending: true)
          .limit(100)
          .get();
      return snapshot.docs
          .map((doc) => MoodEntry.fromMap(doc.data(), id: doc.id))
          .toList();
    } on FirebaseException {
      throw const AppException(
        'Could not load your mood history. Please check your connection.',
      );
    }
  }

  @override
  Future<MoodEntry> addEntry(MoodEntry entry) async {
    try {
      final doc = await _entries().add({
        ...entry.toFirestoreMap(),
        'createdAt': FieldValue.serverTimestamp(),
      });
      return MoodEntry(
        id: doc.id,
        mood: entry.mood,
        note: entry.note,
        createdAt: entry.createdAt,
      );
    } on FirebaseException {
      throw const AppException(
        'Could not save your check-in. Please check your connection.',
      );
    }
  }

  @override
  Future<void> deleteEntry(String id) async {
    try {
      await _entries().doc(id).delete();
    } on FirebaseException {
      throw const AppException(
        'Could not delete that check-in. Please check your connection.',
      );
    }
  }
}
