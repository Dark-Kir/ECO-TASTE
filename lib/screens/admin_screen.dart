import 'package:flutter/material.dart';

import 'add_place_screen.dart';
import 'add_gastro_place_screen.dart';
import 'add_event_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'ADMIN PANEL',
          style: TextStyle(
            color: Color(0xFFD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddPlaceScreen(),
                  ),
                );
              },
              child: adminCard(
                'Добавить ресторан',
              ),
            ),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const AddGastroPlaceScreen(),
                  ),
                );
              },
              child: adminCard(
                'Добавить гастро-точку',
              ),
            ),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddEventScreen(),
                  ),
                );
              },
              child: adminCard(
                'Добавить событие',
              ),
            ),

            adminCard('Пользователи'),

            adminCard('Эко рейтинг'),

          ],
        ),
      ),
    );
  }

  Widget adminCard(String title) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFD4AF37),
        ),
      ),

      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}