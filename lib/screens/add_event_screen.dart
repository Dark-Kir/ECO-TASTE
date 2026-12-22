import 'package:flutter/material.dart';

class AddEventScreen extends StatelessWidget {
  const AddEventScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Добавить событие',
        ),
      ),

      body: const Center(
        child: Text(
          'Форма событий',
        ),
      ),
    );
  }
}