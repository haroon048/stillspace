import 'package:flutter/foundation.dart';

import '../model/favorite_item.dart';
import '../services/analytics_service.dart';
import '../services/favorites_service.dart';

/// Favorite stories, sounds and saved reflections.
class FavoritesProvider extends ChangeNotifier {
  final FavoritesService _service;
  final AnalyticsService? _analytics;

  FavoritesProvider(this._service, {this._analytics});

  List<FavoriteItem> _items = <FavoriteItem>[];
  bool _loaded = false;
  String? _error;

  List<FavoriteItem> get items => _items;
  bool get loaded => _loaded;
  String? get error => _error;

  Set<String> get storyIds =>
      _items.where((i) => i.itemType == 'story').map((i) => i.itemId).toSet();

  Set<String> get soundIds =>
      _items.where((i) => i.itemType == 'sound').map((i) => i.itemId).toSet();

  Set<String> get reflections => _items
      .where((i) => i.itemType == 'reflection')
      .map((i) => i.itemId)
      .toSet();

  Future<void> load() async {
    try {
      _items = await _service.loadFavorites();
      _error = null;
    } catch (e) {
      _error = e.toString();
      _items = <FavoriteItem>[];
    }
    _loaded = true;
    notifyListeners();
  }

  bool _has(String itemType, String itemId) =>
      _items.any((i) => i.id == FavoriteItem.docIdFor(itemType, itemId));

  bool isStoryFavorite(String id) => _has('story', id);
  bool isSoundFavorite(String id) => _has('sound', id);
  bool isReflectionSaved(String text) => _has('reflection', text);

  Future<void> _toggle(
    String itemType,
    String itemId, {
    String title = '',
    String image = '',
  }) async {
    final docId = FavoriteItem.docIdFor(itemType, itemId);
    if (_has(itemType, itemId)) {
      _items = _items.where((i) => i.id != docId).toList();
      notifyListeners();
      await _service.removeFavorite(itemType, itemId);
    } else {
      final item = FavoriteItem(
        id: docId,
        itemId: itemId,
        itemType: itemType,
        title: title,
        image: image,
        createdAt: DateTime.now(),
      );
      _items = [..._items, item];
      notifyListeners();
      await _service.addFavorite(item);
      await _analytics?.logFavoriteAdd(itemType);
    }
  }

  Future<void> toggleStory(String id, {String title = '', String image = ''}) =>
      _toggle('story', id, title: title, image: image);

  Future<void> toggleSound(String id, {String title = '', String image = ''}) =>
      _toggle('sound', id, title: title, image: image);

  Future<void> toggleReflection(String text) =>
      _toggle('reflection', text, title: text);
}
