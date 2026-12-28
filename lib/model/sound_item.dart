import 'firestore_helpers.dart';

/// A nature sound. Bundled sounds play from [audioAsset]; Firestore
/// `sounds` documents may provide [audioUrl] (Storage download URL).
/// Firestore fields: title, description, category, imageUrl, audioUrl,
/// duration, published, createdAt.
class SoundItem {
  final String id;
  final String name;
  final String description;
  final String category;
  final String image;
  final String audioAsset;
  final String audioUrl;
  final int duration;
  final bool published;
  final DateTime? createdAt;

  const SoundItem({
    required this.id,
    required this.name,
    required this.description,
    this.category = 'Nature',
    required this.image,
    this.audioAsset = '',
    this.audioUrl = '',
    this.duration = 0,
    this.published = true,
    this.createdAt,
  });

  String get title => name;
  String get imageUrl => image;
  bool get hasRemoteAudio => audioUrl.startsWith('http');

  factory SoundItem.fromMap(String id, Map<String, dynamic> map) {
    return SoundItem(
      id: id,
      name: stringOr(map['title'] ?? map['name'], 'Nature sound'),
      description: stringOr(map['description']),
      category: stringOr(map['category'], 'Nature'),
      image: stringOr(map['imageUrl'] ?? map['image']),
      audioAsset: stringOr(map['audioAsset']),
      audioUrl: stringOr(map['audioUrl']),
      duration: intOr(map['duration']),
      published: boolOr(map['published'], true),
      createdAt: parseFirestoreDate(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': name,
      'description': description,
      'category': category,
      'imageUrl': image,
      'audioUrl': audioUrl,
      'duration': duration,
      'published': published,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    };
  }
}
