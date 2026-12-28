import 'package:shared_preferences/shared_preferences.dart';

import '../model/favorite_item.dart';
import 'favorites_service.dart';

/// Saves favorites on this device only (browser local storage on web).
/// Migrates the older three-key format on first load.
class LocalFavoritesService implements FavoritesService {
  static const String _itemsKey = 'stillspace.favorites.items';
  static const String _oldStoriesKey = 'stillspace.favorites.stories';
  static const String _oldSoundsKey = 'stillspace.favorites.sounds';
  static const String _oldReflectionsKey = 'stillspace.favorites.reflections';

  @override
  Future<List<FavoriteItem>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_itemsKey);
    if (raw != null) {
      return raw.map(FavoriteItem.fromJson).toList();
    }
    // Migrate old format (sets of ids / reflection texts).
    final migrated = <FavoriteItem>[
      for (final id in prefs.getStringList(_oldStoriesKey) ?? <String>[])
        FavoriteItem(
          id: FavoriteItem.docIdFor('story', id),
          itemId: id,
          itemType: 'story',
        ),
      for (final id in prefs.getStringList(_oldSoundsKey) ?? <String>[])
        FavoriteItem(
          id: FavoriteItem.docIdFor('sound', id),
          itemId: id,
          itemType: 'sound',
        ),
      for (final text in prefs.getStringList(_oldReflectionsKey) ?? <String>[])
        FavoriteItem(
          id: FavoriteItem.docIdFor('reflection', text),
          itemId: text,
          itemType: 'reflection',
          title: text,
        ),
    ];
    if (migrated.isNotEmpty) await _saveAll(migrated);
    return migrated;
  }

  Future<void> _saveAll(List<FavoriteItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_itemsKey, items.map((i) => i.toJson()).toList());
  }

  @override
  Future<void> addFavorite(FavoriteItem item) async {
    final items = await loadFavorites();
    items.removeWhere((i) => i.id == item.id);
    await _saveAll([...items, item]);
  }

  @override
  Future<void> removeFavorite(String itemType, String itemId) async {
    final items = await loadFavorites();
    final docId = FavoriteItem.docIdFor(itemType, itemId);
    await _saveAll(items.where((i) => i.id != docId).toList());
  }
}
