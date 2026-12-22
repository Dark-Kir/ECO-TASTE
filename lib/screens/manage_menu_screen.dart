import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ManageMenuScreen extends StatefulWidget {

  final String placeId;

  const ManageMenuScreen({
    super.key,
    required this.placeId,
  });

  @override
  State<ManageMenuScreen> createState() =>
      _ManageMenuScreenState();
}

class _ManageMenuScreenState
    extends State<ManageMenuScreen> {

  final nameController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  final priceController =
      TextEditingController();

  String selectedCategory = 'Горячее';

  final categories = [
    'Горячее',
    'Салаты',
    'Напитки',
    'Десерты',
    'Закуски',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor: Colors.black,

        title: const Text(
          'Управление меню',
          style: TextStyle(
            color: Color(0xFFD4AF37),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            buildInput(
              nameController,
              'Название блюда',
            ),

            const SizedBox(height: 20),

            buildInput(
              descriptionController,
              'Описание',
              maxLines: 3,
            ),

            const SizedBox(height: 20),

            buildInput(
              priceController,
              'Цена',
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: selectedCategory,

              dropdownColor: Colors.black,

              style: const TextStyle(
                color: Colors.white,
              ),

              decoration: InputDecoration(
                enabledBorder:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(20),

                  borderSide:
                      const BorderSide(
                    color:
                        Color(0xFFD4AF37),
                  ),
                ),
              ),

              items: categories.map((item) {

                return DropdownMenuItem(
                  value: item,
                  child: Text(item),
                );

              }).toList(),

              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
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

                onPressed: saveDish,

                child: const Text(
                  'ДОБАВИТЬ БЛЮДО',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Future<void> saveDish() async {
    try {

      await FirebaseFirestore.instance
          .collection('places')
          .doc(widget.placeId)
          .collection('menu')
          .add({

        'name':
            nameController.text.trim(),

        'description':
            descriptionController.text.trim(),

        'price':
            int.tryParse(
              priceController.text,
            ) ??
            0,

        'category':
            selectedCategory,

        'image': '',

        'createdAt':
            Timestamp.now(),

      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Блюдо добавлено',
          ),
        ),
      );

      nameController.clear();
      descriptionController.clear();
      priceController.clear();

    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не удалось сохранить изменения.')),
      );
    }
  }

  Widget buildInput(
    TextEditingController controller,
    String hint, {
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
}