import 'package:flutter/foundation.dart';

import '../services/favorites_service.dart';

/// Favorite stories, sounds and saved reflections (on this device).
class FavoritesProvider extends ChangeNotifier {
  final FavoritesService _service;

  FavoritesProvider(this._service);

  Set<String> _storyIds = <String>{};
  Set<String> _soundIds = <String>{};
  Set<String> _reflections = <String>{};

  Set<String> get storyIds => _storyIds;
  Set<String> get soundIds => _soundIds;
  Set<String> get reflections => _reflections;

  Future<void> load() async {
    _storyIds = await _service.loadStoryIds();
    _soundIds = await _service.loadSoundIds();
    _reflections = await _service.loadReflections();
    notifyListeners();
  }

  bool isStoryFavorite(String id) => _storyIds.contains(id);
  bool isSoundFavorite(String id) => _soundIds.contains(id);
  bool isReflectionSaved(String text) => _reflections.contains(text);

  Future<void> toggleStory(String id) async {
    _storyIds.contains(id) ? _storyIds.remove(id) : _storyIds.add(id);
    notifyListeners();
    await _service.saveStoryIds(_storyIds);
  }

  Future<void> toggleSound(String id) async {
    _soundIds.contains(id) ? _soundIds.remove(id) : _soundIds.add(id);
    notifyListeners();
    await _service.saveSoundIds(_soundIds);
  }

  Future<void> toggleReflection(String text) async {
    _reflections.contains(text)
        ? _reflections.remove(text)
        : _reflections.add(text);
    notifyListeners();
    await _service.saveReflections(_reflections);
  }
}
