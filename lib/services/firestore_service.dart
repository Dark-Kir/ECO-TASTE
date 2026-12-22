import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/place.dart';

class FirestoreService {
  static final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  static Stream<List<Place>>
      getAllPlaces() {

    return _db
        .collection('places')
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map((doc) {

        return Place.fromFirestore(
          doc,
        );

      }).toList();
    });
  }

  static Stream<List<Place>>
      getPlacesByCategory(
    String category,
  ) {

    return _db
        .collection('places')
        .where(
          'category',
          isEqualTo: category,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map((doc) {

        return Place.fromFirestore(
          doc,
        );

      }).toList();
    });
  }
}