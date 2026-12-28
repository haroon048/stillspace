import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../data/mock_data.dart';
import '../model/reflection.dart';
import '../model/sound_item.dart';
import '../model/story.dart';
import 'content_service.dart';

/// Published public content from Firestore.
///
/// Honest fallback: if a collection is empty (not seeded yet) or the
/// read fails, bundled sample content is returned with
/// [ContentSource.sample] so the UI can label it as sample content
/// instead of pretending it came from the cloud.
class FirebaseContentService implements ContentService {
  final FirebaseFirestore _firestore;

  FirebaseContentService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  Query<Map<String, dynamic>> _storiesQuery(String? category) {
    Query<Map<String, dynamic>> query = _firestore
        .collection('stories')
        .where('published', isEqualTo: true);
    if (category != null && category != 'All') {
      query = query.where('category', isEqualTo: category);
    }
    return query.orderBy('createdAt', descending: true);
  }

  @override
  Future<ContentResult<Story>> fetchStories({
    String? category,
    int limit = 50,
    Object? startAfter,
  }) async {
    final (stories, _) = await fetchStoriesPage(
      category: category,
      limit: limit,
      startAfter: startAfter,
    );
    if (stories.isEmpty) {
      var sample = MockData.stories;
      if (category != null && category != 'All') {
        sample = sample.where((s) => s.category == category).toList();
      }
      return ContentResult(sample, ContentSource.sample);
    }
    return ContentResult(stories, ContentSource.firestore);
  }

  @override
  Future<(List<Story>, Object?)> fetchStoriesPage({
    String? category,
    int limit = 20,
    Object? startAfter,
  }) async {
    try {
      var query = _storiesQuery(category).limit(limit);
      if (startAfter is DocumentSnapshot) {
        query = query.startAfterDocument(startAfter);
      }
      final snapshot = await query.get();
      final stories = snapshot.docs
          .map((doc) => Story.fromMap(doc.id, doc.data()))
          .toList();
      final cursor = snapshot.docs.length == limit ? snapshot.docs.last : null;
      return (stories, cursor);
    } on FirebaseException catch (e) {
      debugPrint('Stories fetch failed: ${e.code} ${e.message}');
      return (const <Story>[], null);
    }
  }

  @override
  Future<Story?> fetchStoryBySlugOrId(String slugOrId) async {
    try {
      final bySlug = await _firestore
          .collection('stories')
          .where('slug', isEqualTo: slugOrId)
          .where('published', isEqualTo: true)
          .limit(1)
          .get();
      if (bySlug.docs.isNotEmpty) {
        final doc = bySlug.docs.first;
        return Story.fromMap(doc.id, doc.data());
      }
      final byId = await _firestore.collection('stories').doc(slugOrId).get();
      if (byId.exists && byId.data() != null) {
        final story = Story.fromMap(byId.id, byId.data()!);
        if (story.published) return story;
      }
    } on FirebaseException catch (e) {
      debugPrint('Story fetch failed: ${e.code} ${e.message}');
    }
    // Bundled sample fallback (labelled by the caller via source).
    for (final story in MockData.stories) {
      if (story.id == slugOrId || story.slug == slugOrId) return story;
    }
    return null;
  }

  @override
  Future<ContentResult<SoundItem>> fetchSounds() async {
    try {
      final snapshot = await _firestore
          .collection('sounds')
          .where('published', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .limit(50)
          .get();
      if (snapshot.docs.isEmpty) {
        return const ContentResult(MockData.sounds, ContentSource.sample);
      }
      final sounds = snapshot.docs.map((doc) {
        final sound = SoundItem.fromMap(doc.id, doc.data());
        // Keep bundled audio as fallback when the doc id matches a
        // bundled sound and no Storage URL is set yet.
        if (!sound.hasRemoteAudio && sound.audioAsset.isEmpty) {
          for (final bundled in MockData.sounds) {
            if (bundled.id == sound.id) {
              return SoundItem(
                id: sound.id,
                name: sound.name,
                description: sound.description,
                category: sound.category,
                image: sound.image.isEmpty ? bundled.image : sound.image,
                audioAsset: bundled.audioAsset,
                audioUrl: sound.audioUrl,
                duration: sound.duration,
                published: sound.published,
                createdAt: sound.createdAt,
              );
            }
          }
        }
        return sound;
      }).toList();
      return ContentResult(sounds, ContentSource.firestore);
    } on FirebaseException catch (e) {
      debugPrint('Sounds fetch failed: ${e.code} ${e.message}');
      return const ContentResult(MockData.sounds, ContentSource.sample);
    }
  }

  @override
  Future<ContentResult<Reflection>> fetchReflections() async {
    try {
      final snapshot = await _firestore
          .collection('reflections')
          .where('published', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .limit(60)
          .get();
      if (snapshot.docs.isEmpty) {
        return ContentResult(MockData.reflections, ContentSource.sample);
      }
      final reflections = snapshot.docs
          .map((doc) => Reflection.fromMap(doc.id, doc.data()))
          .toList();
      return ContentResult(reflections, ContentSource.firestore);
    } on FirebaseException catch (e) {
      debugPrint('Reflections fetch failed: ${e.code} ${e.message}');
      return ContentResult(MockData.reflections, ContentSource.sample);
    }
  }
}
