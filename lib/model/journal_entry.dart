import 'dart:convert';

/// One journal entry. Saved on this device only (shared_preferences).
/// In the Firebase phase this same model will map to a Firestore document.
class JournalEntry {
  final String id;
  final String title;
  final String body;

  /// Gratitude / Let It Go / Letters to Myself / Daily / Reflection
  final String category;
  final DateTime createdAt;

  const JournalEntry({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.createdAt,
  });

  JournalEntry copyWith({String? title, String? body, String? category}) {
    return JournalEntry(
      id: id,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory JournalEntry.fromMap(Map<String, dynamic> map) {
    return JournalEntry(
      id: map['id'] as String,
      title: map['title'] as String? ?? '',
      body: map['body'] as String? ?? '',
      category: map['category'] as String? ?? 'Daily',
      createdAt:
          DateTime.tryParse(map['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory JournalEntry.fromJson(String source) =>
      JournalEntry.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
