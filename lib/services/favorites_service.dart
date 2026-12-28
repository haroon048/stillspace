import '../model/favorite_item.dart';

/// Favorites contract. Firebase mode: users/{uid}/favorites.
/// Local demo mode: on-device storage.
abstract class FavoritesService {
  Future<List<FavoriteItem>> loadFavorites();
  Future<void> addFavorite(FavoriteItem item);
  Future<void> removeFavorite(String itemType, String itemId);
}
