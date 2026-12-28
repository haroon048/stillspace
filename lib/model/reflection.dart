import 'firestore_helpers.dart';

/// One daily reflection (Firestore `reflections` collection):
/// thought, affirmation, question, category, published, createdAt.
/// The gratitude prompt is kept inside [question] for bundled items or
/// as its own field when present in Firestore.
class Reflection {
  final String id;
  final String thought;
  final String affirmation;
  final String gratitudePrompt;
  final String question;
  final String category;
  final bool published;
  final DateTime? createdAt;

  const Reflection({
    required this.id,
    required this.thought,
    required this.affirmation,
    this.gratitudePrompt = '',
    required this.question,
    this.category = 'Daily',
    this.published = true,
    this.createdAt,
  });

  factory Reflection.fromMap(String id, Map<String, dynamic> map) {
    return Reflection(
      id: id,
      thought: stringOr(map['thought']),
      affirmation: stringOr(map['affirmation']),
      gratitudePrompt: stringOr(map['gratitudePrompt']),
      question: stringOr(map['question']),
      category: stringOr(map['category'], 'Daily'),
      published: boolOr(map['published'], true),
      createdAt: parseFirestoreDate(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'thought': thought,
      'affirmation': affirmation,
      'gratitudePrompt': gratitudePrompt,
      'question': question,
      'category': category,
      'published': published,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    };
  }
}
