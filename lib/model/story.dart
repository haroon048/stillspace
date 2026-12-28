import 'firestore_helpers.dart';

/// A peaceful reading story.
///
/// Bundled sample stories and Firestore `stories` documents share this
/// model. Firestore fields: title, slug, description, content,
/// coverImage, category, author, readingTime, featured, published,
/// createdAt, updatedAt.
class Story {
  final String id;
  final String slug;
  final String title;
  final String category;
  final String excerpt;
  final int minutes;
  final String image;
  final bool featured;
  final bool published;
  final String author;
  final List<String> body;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Story({
    required this.id,
    String? slug,
    required this.title,
    required this.category,
    required this.excerpt,
    required this.minutes,
    required this.image,
    this.featured = false,
    this.published = true,
    required this.author,
    required this.body,
    this.createdAt,
    this.updatedAt,
  }) : slug = slug ?? id;

  String get description => excerpt;
  String get coverImage => image;
  int get readingTime => minutes;
  String get content => body.join('\n\n');

  factory Story.fromMap(String id, Map<String, dynamic> map) {
    return Story(
      id: id,
      slug: stringOr(map['slug'], id),
      title: stringOr(map['title'], 'Untitled story'),
      category: stringOr(map['category'], 'Calm Mind'),
      excerpt: stringOr(map['description'] ?? map['excerpt']),
      minutes: intOr(map['readingTime'] ?? map['minutes'], 4),
      image: stringOr(map['coverImage'] ?? map['image']),
      featured: boolOr(map['featured']),
      published: boolOr(map['published'], true),
      author: stringOr(map['author'], 'StillSpace Studio'),
      body: stringListOr(map['content'] ?? map['body']),
      createdAt: parseFirestoreDate(map['createdAt']),
      updatedAt: parseFirestoreDate(map['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'slug': slug,
      'description': excerpt,
      'content': content,
      'coverImage': image,
      'category': category,
      'author': author,
      'readingTime': minutes,
      'featured': featured,
      'published': published,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }
}
