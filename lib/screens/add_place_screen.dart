import 'dart:io';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

import 'manage_menu_screen.dart';

class AddPlaceScreen extends StatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  State<AddPlaceScreen> createState() =>
      _AddPlaceScreenState();
}

class _AddPlaceScreenState
    extends State<AddPlaceScreen> {

  /// 🔹 CONTROLLERS

  final nameController =
      TextEditingController();

  final cuisineController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  final phoneController =
      TextEditingController();

  final instagramController =
      TextEditingController();

  final mapController =
      TextEditingController();

  final scheduleController =
      TextEditingController();

  /// 🌍 ЛОКАЦИЯ

  String selectedLocation = 'Балхаш';

  final locations = [

    'Балхаш',
    'Торангалык',
    'Чубар-Тюбек',
    'Барковское',

  ];

  /// 🍽 CATEGORY

  String selectedCategory = 'restaurant';

  final categories = [

    'restaurant',
    'gastro',
    'coffee',
    'bar',
    'streetfood',

  ];

  /// 📸 LOGO

  File? logoFile;

  /// 🌱 ECO

  double cleanliness = 5;

  int localProducts = 5;

  int noPlastic = 5;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(

        backgroundColor: Colors.black,

        title: const Text(

          'Добавить заведение',

          style: TextStyle(
            color: Color(0xFFD4AF37),
          ),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            buildInput(
              controller: nameController,
              hint: 'Название',
            ),

            const SizedBox(height: 20),

            buildInput(
              controller: cuisineController,
              hint: 'Кухня',
            ),

            const SizedBox(height: 20),

            buildInput(
              controller: phoneController,
              hint: 'Телефон',
            ),

            const SizedBox(height: 20),

            buildInput(
              controller: instagramController,
              hint: 'Instagram URL',
            ),

            const SizedBox(height: 20),

            buildInput(
              controller: mapController,
              hint: '2GIS URL',
            ),

            const SizedBox(height: 20),

            buildInput(
              controller: scheduleController,
              hint: 'График работы',
            ),

            const SizedBox(height: 20),

            buildInput(
              controller: descriptionController,
              hint: 'Описание',
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            /// 🌍 LOCATION

            buildDropdown(

              value: selectedLocation,

              items: locations,

              onChanged: (value) {

                setState(() {
                  selectedLocation = value!;
                });

              },
            ),

            const SizedBox(height: 20),

            /// 🍽 CATEGORY

            buildDropdown(

              value: selectedCategory,

              items: categories,

              onChanged: (value) {

                setState(() {
                  selectedCategory = value!;
                });

              },
            ),

            const SizedBox(height: 30),

            /// 📸 LOGO

            SizedBox(

              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFFD4AF37),
                ),

                onPressed: pickLogo,

                child: const Text(

                  'ЗАГРУЗИТЬ ЛОГО',

                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (logoFile != null)

              ClipRRect(

                borderRadius:
                    BorderRadius.circular(20),

                child: Image.file(

                  logoFile!,

                  height: 180,
                  width: double.infinity,

                  fit: BoxFit.cover,
                ),
              ),

            const SizedBox(height: 30),

            /// 🌱 ECO

            ecoSlider(
              'Чистота',
              cleanliness,
              (value) {

                setState(() {
                  cleanliness = value;
                });

              },
            ),

            ecoSlider(
              'Локальные продукты',
              localProducts.toDouble(),
              (value) {

                setState(() {
                  localProducts =
                      value.toInt();
                });

              },
            ),

            ecoSlider(
              'Без пластика',
              noPlastic.toDouble(),
              (value) {

                setState(() {
                  noPlastic =
                      value.toInt();
                });

              },
            ),

            const SizedBox(height: 40),

            SizedBox(

              width: double.infinity,
              height: 55,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFFD4AF37),
                ),

                onPressed: savePlace,

                child: const Text(

                  'СОЗДАТЬ ЗАВЕДЕНИЕ',

                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

          ],
        ),
      ),
    );
  }

  /// 🔥 SAVE PLACE

  Future<void> savePlace() async {

    try {

      final ecoScore = double.parse(

        (
          (
            cleanliness +
            localProducts +
            noPlastic
          ) / 3
        ).toStringAsFixed(1),
      );

      /// 🔹 document id

      final placeId =

          nameController.text
              .trim()
              .toLowerCase()
              .replaceAll(' ', '_')
              .replaceAll(
                RegExp(
                  r'[^a-zA-Z0-9а-яА-Я_]',
                ),
                '',
              );

      /// 🔹 LOGO URL

      String logoUrl = '';

      if (logoFile != null) {

        final storageRef =

            FirebaseStorage.instance
                .ref()
                .child(
                  'places/$placeId/logo.png',
                );

        await storageRef.putFile(
          logoFile!,
        );

        logoUrl =
            await storageRef.getDownloadURL();
      }

      /// 🔥 FIRESTORE

      await FirebaseFirestore.instance

          .collection('places')

          .doc(placeId)

          .set({

        'name':
            nameController.text.trim(),

        'category':
            selectedCategory,

        'cuisine':
            cuisineController.text.trim(),

        'description':
            descriptionController.text.trim(),

        'phone':
            phoneController.text.trim(),

        'instagramUrl':
            instagramController.text.trim(),

        'mapUrl':
            mapController.text.trim(),

        'schedule':
            scheduleController.text.trim(),

        'location':
            selectedLocation,

        'logo':
            logoUrl,

        'gallery': [],

        'rating': 0,

        'ratingsCount': 0,

        'createdAt':
            Timestamp.now(),

        'ecoRating': {

          'cleanliness':
              cleanliness,

          'localProducts':
              localProducts,

          'noPlastic':
              noPlastic,

          'ecoScore':
              ecoScore,

        },
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context)

          .showSnackBar(

        const SnackBar(

          content: Text(
            'Заведение создано',
          ),
        ),
      );

      Navigator.push(

        context,

        MaterialPageRoute(

          builder: (_) => ManageMenuScreen(
            placeId: placeId,
          ),
        ),
      );

    } catch (e) {

      print(e);

    }
  }

  /// 📸 PICK LOGO

  Future<void> pickLogo() async {

    final picker = ImagePicker();

    final picked = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (picked != null) {

      setState(() {

        logoFile = File(picked.path);

      });
    }
  }

  /// 🔹 INPUT

  Widget buildInput({

    required TextEditingController controller,

    required String hint,

    int maxLines = 1,

  }) {

    return TextField(

      controller: controller,

      maxLines: maxLines,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: const TextStyle(
          color: Colors.white54,
        ),

        enabledBorder: OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(20),

          borderSide: const BorderSide(
            color: Color(0xFFD4AF37),
          ),
        ),
      ),
    );
  }

  /// 🔹 DROPDOWN

  Widget buildDropdown({

    required String value,

    required List<String> items,

    required Function(String?) onChanged,

  }) {

    return DropdownButtonFormField<String>(

      value: value,

      dropdownColor: Colors.black,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        enabledBorder: OutlineInputBorder(

          borderRadius:
              BorderRadius.circular(20),

          borderSide: const BorderSide(
            color: Color(0xFFD4AF37),
          ),
        ),
      ),

      items: items.map((item) {

        return DropdownMenuItem(

          value: item,

          child: Text(item),
        );

      }).toList(),

      onChanged: onChanged,
    );
  }

  /// 🌱 ECO SLIDER

  Widget ecoSlider(

    String title,

    double value,

    Function(double) onChanged,

  ) {

    return Column(

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Text(

          '$title: ${value.toInt()}',

          style: const TextStyle(
            color: Colors.white,
          ),
        ),

        Slider(

          value: value,

          min: 1,
          max: 5,

          divisions: 4,

          activeColor:
              const Color(0xFFD4AF37),

          onChanged: onChanged,
        ),

        const SizedBox(height: 10),

      ],
    );
  }
}