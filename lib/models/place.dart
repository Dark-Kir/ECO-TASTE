import 'package:cloud_firestore/cloud_firestore.dart';

/// 🌿 ECO MODEL
class EcoRating {
  final int cleanliness;
  final int localProducts;
  final int noPlastic;

  const EcoRating({
    required this.cleanliness,
    required this.localProducts,
    required this.noPlastic,
  });

  /// 🌿 FIREBASE → ECO MODEL
  factory EcoRating.fromMap(dynamic map) {

    print('ECO MODEL RAW = $map');

    if (map == null) {
      return const EcoRating(
        cleanliness: 0,
        localProducts: 0,
        noPlastic: 0,
      );
    }

    final eco = Map<String, dynamic>.from(map);

    int parse(dynamic value) {

      print('PARSING VALUE = $value');

      if (value == null) return 0;

      if (value is int) return value;

      if (value is double) return value.toInt();

      if (value is num) return value.toInt();

      return int.tryParse(value.toString()) ?? 0;
    }

    final normalized = <String, dynamic>{};

eco.forEach((key, value) {
  normalized[key.toString().trim()] = value;
});

print('NORMALIZED MAP = $normalized');

final clean = parse(normalized['cleanliness']);
final local = parse(normalized['localProducts']);
final plastic = parse(normalized['noPlastic']);

    print('FINAL CLEAN = $clean');
    print('FINAL LOCAL = $local');
    print('FINAL PLASTIC = $plastic');

    return EcoRating(
      cleanliness: clean,
      localProducts: local,
      noPlastic: plastic,
    );
  }

  double get score {
    return (cleanliness + localProducts + noPlastic) / 3;
  }
}

class Place {
  final String id;
  final String name;
  final String category;
  final String subcategory;
  final String location;
  final String cuisine;
  final double rating;
  final String phone;
  final String schedule;
  final String description;

  final String mainImage;
  final String logo;

  final String extraInfo;
  final List<String> gallery;

  final String? instagramUrl;
  final String? mapUrl;

  /// 🌿 ECO
  final EcoRating ecoRating;

  const Place({
    required this.id,
    required this.name,
    required this.category,
    required this.subcategory,
    required this.location,
    required this.cuisine,
    required this.rating,
    required this.phone,
    required this.schedule,
    required this.description,
    required this.extraInfo,
    required this.gallery,
    this.mainImage = '',
    this.logo = '',
    this.instagramUrl,
    this.mapUrl,
    required this.ecoRating,
  });

  factory Place.fromMap(String id, Map<String, dynamic> map) {

    print('FULL PLACE MAP = $map');

    final instagram = _cleanUrl(map['instagramUrl']);
    final mapUrl = _cleanUrl(map['mapUrl']);

    print('INSTAGRAM CLEAN: $instagram');
    print('MAP CLEAN: $mapUrl');

    print('ECO MAP FROM FIREBASE: ${map['ecoRating']}');

    return Place(
      id: id,
      name: (map['name'] ?? '').toString(),
      category: (map['category'] ?? '').toString(),
      subcategory: (map['subcategory'] ?? '').toString(),
      location: (map['location'] ?? '').toString(),
      cuisine: (map['cuisine'] ?? '').toString(),

      /// 🔥 FIX DOUBLE
      rating: ((map['rating'] ?? 0) as num).toDouble(),

      phone: (map['phone'] ?? '').toString(),
      schedule: (map['schedule'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      extraInfo: (map['extraInfo'] ?? '').toString(),

      gallery: (map['gallery'] is List)
          ? List<String>.from(map['gallery'])
          : [],

      mainImage: (map['mainImage'] ?? '').toString().trim(),
      logo: (map['logo'] ?? '').toString().trim(),

      instagramUrl: instagram,
      mapUrl: mapUrl,

      /// 🌿 ECO FROM FIREBASE
      ecoRating: EcoRating.fromMap(
        map['ecoRating'],
      ),
    );
  }

  factory Place.fromFirestore(DocumentSnapshot doc) {

    final raw = doc.data();

    print('RAW DOC = $raw');

    final data = Map<String, dynamic>.from(
      raw as Map,
    );

    return Place.fromMap(doc.id, data);
  }

  static String? _cleanUrl(dynamic value) {
    if (value == null) return null;

    String url = value.toString().trim();

    url = url.replaceAll('\n', '');
    url = url.replaceAll('\r', '');
    url = url.replaceAll('"', '');

    if (!url.startsWith('http')) {
      url = 'https://$url';
    }

    return url;
  }

  Map<String, dynamic> toMap() {

  final ecoScore =
      ((ecoRating.cleanliness +
              ecoRating.localProducts +
              ecoRating.noPlastic) /
          3);

  return {
    'name': name,
    'category': category,
    'subcategory': subcategory,
    'location': location,
    'cuisine': cuisine,
    'rating': rating,
    'phone': phone,
    'schedule': schedule,
    'description': description,
    'extraInfo': extraInfo,
    'gallery': gallery,
    'mainImage': mainImage,
    'logo': logo,
    'instagramUrl': instagramUrl,
    'mapUrl': mapUrl,

    /// 🌿 ECO SAVE
    'ecoRating': {
      'cleanliness': ecoRating.cleanliness,
      'localProducts': ecoRating.localProducts,
      'noPlastic': ecoRating.noPlastic,
    },

    /// 🌿 AUTO ECO SCORE
    'ecoScore': ecoScore,
  };
}
}