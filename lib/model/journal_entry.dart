import 'dart:convert';

import 'firestore_helpers.dart';

/// One journal entry. Firebase mode: users/{uid}/journalEntries/{id}
/// with fields title, content, category, mood, createdAt, updatedAt.
/// Local demo mode stores the same shape on-device.
class JournalEntry {
  final String id;
  final String title;
  final String body;
  final String category;
  final String mood;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const JournalEntry({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    this.mood = '',
    required this.createdAt,
    this.updatedAt,
  });

  String get content => body;

  JournalEntry copyWith({
    String? title,
    String? body,
    String? category,
    String? mood,
    DateTime? updatedAt,
  }) {
    return JournalEntry(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      mood: mood ?? this.mood,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'content': body,
      'category': category,
      'mood': mood,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  Map<String, dynamic> toFirestoreMap() {
    return {
      'title': title,
      'content': body,
      'category': category,
      'mood': mood,
    };
  }

  factory JournalEntry.fromMap(Map<String, dynamic> map, {String? id}) {
    return JournalEntry(
      id: id ?? stringOr(map['id']),
      title: stringOr(map['title']),
      body: stringOr(map['content'] ?? map['body']),
      category: stringOr(map['category'], 'Daily'),
      mood: stringOr(map['mood']),
      createdAt: parseFirestoreDate(map['createdAt']) ?? DateTime.now(),
      updatedAt: parseFirestoreDate(map['updatedAt']),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory JournalEntry.fromJson(String source) =>
      JournalEntry.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
