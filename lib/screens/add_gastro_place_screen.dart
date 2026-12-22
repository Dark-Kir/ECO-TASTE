import 'package:flutter/material.dart';

class AddGastroPlaceScreen extends StatelessWidget {
  const AddGastroPlaceScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Добавить гастро-точку',
        ),
      ),

      body: const Center(
        child: Text(
          'Форма гастро-точек',
        ),
      ),
    );
  }
}