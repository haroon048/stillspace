import '../data/mock_data.dart';
import '../model/reflection.dart';
import '../model/sound_item.dart';
import '../model/story.dart';
import 'content_service.dart';

/// Bundled sample content (local demo mode). The UI labels this as
/// sample content — it is not presented as live cloud data.
class LocalContentService implements ContentService {
  @override
  Future<ContentResult<Story>> fetchStories({
    String? category,
    int limit = 50,
    Object? startAfter,
  }) async {
    var stories = MockData.stories;
    if (category != null && category != 'All') {
      stories = stories.where((s) => s.category == category).toList();
    }
    return ContentResult(stories.take(limit).toList(), ContentSource.sample);
  }

  @override
  Future<(List<Story>, Object?)> fetchStoriesPage({
    String? category,
    int limit = 20,
    Object? startAfter,
  }) async {
    final result = await fetchStories(category: category, limit: limit);
    return (result.items, null);
  }

  @override
  Future<Story?> fetchStoryBySlugOrId(String slugOrId) async {
    for (final story in MockData.stories) {
      if (story.id == slugOrId || story.slug == slugOrId) return story;
    }
    return null;
  }

  @override
  Future<ContentResult<SoundItem>> fetchSounds() async {
    return const ContentResult(MockData.sounds, ContentSource.sample);
  }

  @override
  Future<ContentResult<Reflection>> fetchReflections() async {
    return ContentResult(MockData.reflections, ContentSource.sample);
  }
}
