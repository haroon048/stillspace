/// Favorites storage contract.
///
/// FIREBASE PHASE: implement with Firestore
/// (users/{uid}/favorites) and swap in main.dart.
abstract class FavoritesService {
  Future<Set<String>> loadStoryIds();
  Future<Set<String>> loadSoundIds();
  Future<Set<String>> loadReflections();
  Future<void> saveStoryIds(Set<String> ids);
  Future<void> saveSoundIds(Set<String> ids);
  Future<void> saveReflections(Set<String> reflections);
}
