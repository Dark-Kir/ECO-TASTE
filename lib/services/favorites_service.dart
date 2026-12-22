import 'package:cloud_firestore/cloud_firestore.dart';

import 'auth_service.dart';

class FavoritesService {
  static final _db =
      FirebaseFirestore.instance;

  static String? get _uid =>
      AuthService.currentUser?.uid;

  static Future<void> addToFavorites(
    String placeId,
  ) async {

    if (_uid == null) {

      return;
    }

    await _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .doc(placeId)
        .set({

      'createdAt':
          FieldValue.serverTimestamp(),

    });
  }

  static Future<void> removeFromFavorites(
    String placeId,
  ) async {

    if (_uid == null) {

      return;
    }

    await _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .doc(placeId)
        .delete();
  }

  static Future<bool> isFavorite(
    String placeId,
  ) async {

    if (_uid == null) {
      return false;
    }

    final doc = await _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .doc(placeId)
        .get();

    return doc.exists;
  }

  static Stream<bool> isFavoriteStream(
    String placeId,
  ) {

    if (_uid == null) {
      return const Stream.empty();
    }

    return _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .doc(placeId)
        .snapshots()
        .map((doc) => doc.exists);
  }

  static Stream<List<String>>
      getFavorites() {

    if (_uid == null) {
      return const Stream.empty();
    }

    return _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map((doc) => doc.id)
          .toList();
    });
  }
}