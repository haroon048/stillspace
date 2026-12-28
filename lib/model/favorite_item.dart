import 'dart:convert';

import 'firestore_helpers.dart';

/// One favorite (Firestore users/{uid}/favorites/{favoriteId}):
/// itemId, itemType (story|sound|reflection), title, image, createdAt.
class FavoriteItem {
  /// Document id, e.g. story_the-lake-at-dawn (stable per item).
  final String id;
  final String itemId;
  final String itemType;
  final String title;
  final String image;
  final DateTime? createdAt;

  const FavoriteItem({
    required this.id,
    required this.itemId,
    required this.itemType,
    this.title = '',
    this.image = '',
    this.createdAt,
  });

  static String docIdFor(String itemType, String itemId) {
    // Reflection favorites are keyed by their text in the UI; keep the
    // document id short and Firestore-safe with a simple hash.
    if (itemType == 'reflection') {
      return 'reflection_${_stableHash(itemId)}';
    }
    return '${itemType}_$itemId';
  }

  static String _stableHash(String input) {
    var hash = 0;
    for (final unit in input.codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }
    return hash.toRadixString(16);
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'itemId': itemId,
    'itemType': itemType,
    'title': title,
    'image': image,
    if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
  };

  Map<String, dynamic> toFirestoreMap() => {
    'itemId': itemId,
    'itemType': itemType,
    'title': title,
    'image': image,
  };

  factory FavoriteItem.fromMap(Map<String, dynamic> map, {String? id}) {
    return FavoriteItem(
      id: id ?? stringOr(map['id']),
      itemId: stringOr(map['itemId']),
      itemType: stringOr(map['itemType']),
      title: stringOr(map['title']),
      image: stringOr(map['image']),
      createdAt: parseFirestoreDate(map['createdAt']),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory FavoriteItem.fromJson(String source) =>
      FavoriteItem.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
