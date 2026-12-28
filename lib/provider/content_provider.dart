import 'package:flutter/foundation.dart';

import '../data/mock_data.dart';
import '../model/reflection.dart';
import '../model/sound_item.dart';
import '../model/story.dart';
import '../services/content_service.dart';

/// Public content (stories, sounds, reflections) for the whole app.
///
/// Firebase mode reads published Firestore documents. When a
/// collection is empty or unreachable, bundled sample content is
/// shown and [usingSampleContent] is true so the UI can label it
/// honestly.
class ContentProvider extends ChangeNotifier {
  final ContentService _service;

  ContentProvider(this._service);

  List<Story> _stories = MockData.stories;
  List<SoundItem> _sounds = MockData.sounds;
  List<Reflection> _reflections = MockData.reflections;
  bool _loading = true;
  bool _usingSampleContent = true;
  String? _error;

  List<Story> get stories => _stories;
  List<SoundItem> get sounds => _sounds;
  List<Reflection> get reflections => _reflections;
  bool get loading => _loading;
  bool get usingSampleContent => _usingSampleContent;
  String? get error => _error;

  Story? storyById(String idOrSlug) {
    for (final story in _stories) {
      if (story.id == idOrSlug || story.slug == idOrSlug) return story;
    }
    return null;
  }

  /// Deterministic daily reflection (same for everyone that day,
  /// rotates by date; [offset] lets the UI preview other days).
  Reflection reflectionForDay(int daySeed, {int offset = 0}) {
    final list = _reflections.isEmpty ? MockData.reflections : _reflections;
    return list[(daySeed + offset) % list.length];
  }

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    try {
      final results = await Future.wait([
        _service.fetchStories(),
        _service.fetchSounds(),
        _service.fetchReflections(),
      ]);
      final stories = results[0] as ContentResult<Story>;
      final sounds = results[1] as ContentResult<SoundItem>;
      final reflections = results[2] as ContentResult<Reflection>;
      if (stories.items.isNotEmpty) _stories = stories.items;
      if (sounds.items.isNotEmpty) _sounds = sounds.items;
      if (reflections.items.isNotEmpty) _reflections = reflections.items;
      _usingSampleContent =
          stories.source == ContentSource.sample ||
          sounds.source == ContentSource.sample ||
          reflections.source == ContentSource.sample;
      _error = null;
    } catch (e) {
      debugPrint('Content load failed, keeping sample content: $e');
      _error =
          'Live content could not be loaded. '
          'Showing sample content for now.';
      _usingSampleContent = true;
    }
    _loading = false;
    notifyListeners();
  }
}
