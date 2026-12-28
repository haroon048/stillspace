import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/favorite_item.dart';
import 'auth_errors.dart';
import 'favorites_service.dart';

/// Favorites in Firestore at users/{uid}/favorites (owner-only rules).
class FirebaseFavoritesService implements FavoritesService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  FirebaseFavoritesService({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _firestore = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _favorites() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw const AppException('Please log in to save favorites.');
    }
    return _firestore.collection('users').doc(uid).collection('favorites');
  }

  @override
  Future<List<FavoriteItem>> loadFavorites() async {
    if (_auth.currentUser == null) return const [];
    try {
      final snapshot = await _favorites()
          .orderBy('createdAt', descending: true)
          .limit(300)
          .get();
      return snapshot.docs
          .map((doc) => FavoriteItem.fromMap(doc.data(), id: doc.id))
          .toList();
    } on FirebaseException {
      throw const AppException(
        'Could not load your favorites. Please check your connection.',
      );
    }
  }

  @override
  Future<void> addFavorite(FavoriteItem item) async {
    try {
      await _favorites().doc(item.id).set({
        ...item.toFirestoreMap(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    } on FirebaseException {
      throw const AppException(
        'Could not save that favorite. Please check your connection.',
      );
    }
  }

  @override
  Future<void> removeFavorite(String itemType, String itemId) async {
    try {
      await _favorites().doc(FavoriteItem.docIdFor(itemType, itemId)).delete();
    } on FirebaseException {
      throw const AppException(
        'Could not remove that favorite. Please check your connection.',
      );
    }
  }
}
