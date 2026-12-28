import '../model/reflection.dart';
import '../model/sound_item.dart';
import '../model/story.dart';

/// Where the displayed content came from, so the UI can label
/// bundled sample content honestly.
enum ContentSource { firestore, sample }

class ContentResult<T> {
  final List<T> items;
  final ContentSource source;
  const ContentResult(this.items, this.source);
}

/// Public content contract: stories, sounds, reflections.
/// Firebase mode reads published Firestore documents; when the
/// collection is empty (not seeded yet) or unreachable, bundled
/// sample content is returned and labelled as sample.
abstract class ContentService {
  Future<ContentResult<Story>> fetchStories({
    String? category,
    int limit = 50,
    Object? startAfter,
  });

  /// Next page cursor support: returns stories plus an opaque cursor
  /// to pass back as startAfter. Null cursor = no more pages.
  Future<(List<Story>, Object?)> fetchStoriesPage({
    String? category,
    int limit = 20,
    Object? startAfter,
  });

  Future<Story?> fetchStoryBySlugOrId(String slugOrId);
  Future<ContentResult<SoundItem>> fetchSounds();
  Future<ContentResult<Reflection>> fetchReflections();
}
