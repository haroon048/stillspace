import 'package:shared_preferences/shared_preferences.dart';

import 'favorites_service.dart';

/// Saves favorites on this device only (browser local storage on web).
class LocalFavoritesService implements FavoritesService {
  static const String _storiesKey = 'stillspace.favorites.stories';
  static const String _soundsKey = 'stillspace.favorites.sounds';
  static const String _reflectionsKey = 'stillspace.favorites.reflections';

  Future<Set<String>> _load(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(key) ?? <String>[]).toSet();
  }

  Future<void> _save(String key, Set<String> values) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(key, values.toList());
  }

  @override
  Future<Set<String>> loadStoryIds() => _load(_storiesKey);

  @override
  Future<Set<String>> loadSoundIds() => _load(_soundsKey);

  @override
  Future<Set<String>> loadReflections() => _load(_reflectionsKey);

  @override
  Future<void> saveStoryIds(Set<String> ids) => _save(_storiesKey, ids);

  @override
  Future<void> saveSoundIds(Set<String> ids) => _save(_soundsKey, ids);

  @override
  Future<void> saveReflections(Set<String> reflections) =>
      _save(_reflectionsKey, reflections);
}
