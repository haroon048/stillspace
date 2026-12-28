import 'dart:convert';

import 'firestore_helpers.dart';

/// One mood check-in (Firestore users/{uid}/moodEntries/{entryId}):
/// mood, note, createdAt. Private to the owner.
class MoodEntry {
  final String id;

  /// Mood key, e.g. stressed / tired / anxious / sad / calm / focused.
  final String mood;
  final String note;
  final DateTime createdAt;

  const MoodEntry({
    required this.id,
    required this.mood,
    this.note = '',
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'mood': mood,
    'note': note,
    'createdAt': createdAt.toIso8601String(),
  };

  Map<String, dynamic> toFirestoreMap() => {'mood': mood, 'note': note};

  factory MoodEntry.fromMap(Map<String, dynamic> map, {String? id}) {
    return MoodEntry(
      id: id ?? stringOr(map['id']),
      mood: stringOr(map['mood']),
      note: stringOr(map['note']),
      createdAt: parseFirestoreDate(map['createdAt']) ?? DateTime.now(),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory MoodEntry.fromJson(String source) =>
      MoodEntry.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
