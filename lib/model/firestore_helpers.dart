// Helpers for reading Firestore-shaped maps without importing
// cloud_firestore into the model layer (keeps models unit-testable).

// Parses a value that may be a Firestore Timestamp, an ISO string,
// epoch milliseconds, or null.
DateTime? parseFirestoreDate(dynamic value) {
  if (value == null) return null;
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
  // Firestore Timestamp has a toDate() method; call it dynamically so
  // models do not depend on the cloud_firestore package.
  try {
    final result = (value as dynamic).toDate();
    if (result is DateTime) return result;
  } catch (_) {
    // Not a Timestamp — fall through to null.
  }
  return null;
}

String stringOr(dynamic value, [String fallback = '']) =>
    value is String ? value : fallback;

int intOr(dynamic value, [int fallback = 0]) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return fallback;
}

bool boolOr(dynamic value, [bool fallback = false]) =>
    value is bool ? value : fallback;

List<String> stringListOr(dynamic value) {
  if (value is List) {
    return value.whereType<String>().toList();
  }
  if (value is String && value.isNotEmpty) {
    // Firestore stores story content as one string with blank lines
    // between paragraphs; split it back for the reading UI.
    return value
        .split(RegExp(r'\n\s*\n'))
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();
  }
  return const [];
}

Map<String, dynamic> mapOr(dynamic value) {
  if (value is Map) {
    return value.map((k, v) => MapEntry(k.toString(), v));
  }
  return const {};
}
