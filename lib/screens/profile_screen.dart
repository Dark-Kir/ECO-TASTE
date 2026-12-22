import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';

import 'favorites_screen.dart';
import 'admin_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: StreamBuilder<User?>(
        stream:
            FirebaseAuth.instance
                .idTokenChanges(),

        builder: (context, snapshot) {

          final user = snapshot.data;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                const SizedBox(height: 20),

                const Text(
                  'Профиль',

                  style: TextStyle(
                    fontSize: 34,
                    fontWeight:
                        FontWeight.w600,

                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 28),

                CircleAvatar(
                  radius: 50,

                  backgroundColor:
                      const Color(0xFFD4B483),

                  backgroundImage:
                      user?.photoURL != null
                          ? NetworkImage(
                              user!.photoURL!,
                            )
                          : null,

                  child:
                      user?.photoURL == null
                          ? const Icon(
                              Icons.person,
                              size: 50,
                              color: Colors.white,
                            )
                          : null,
                ),

                const SizedBox(height: 16),

                Text(
                  user?.displayName ??
                      'Гость',

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  user?.email ??
                      'Добро пожаловать в Balkhash Taste',

                  style: TextStyle(
                    color:
                        Colors.grey.shade700,

                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 20),

                if (user == null || user.isAnonymous)

                  ElevatedButton(
                    onPressed: () async {
                      await AuthService
                          .signInWithGoogle();
                    },

                    child: const Text(
                      'Войти через Google',
                    ),
                  )

                else

                  ElevatedButton(
                    onPressed: () async {
                      await AuthService
                          .signOut();
                    },

                    child: const Text(
                      'Выйти',
                    ),
                  ),

                const SizedBox(height: 30),

                _profileItem(
                  context,
                  Icons.favorite,
                  'Избранные места',

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const FavoritesScreen(),
                      ),
                    );
                  },
                ),

                _profileItem(
                  context,
                  Icons.settings,
                  'Настройки',

                  onTap: () {},
                ),

                if (user != null && !user.isAnonymous)
                  FutureBuilder<bool>(
                    key: ValueKey(user.uid),
                    future: AuthService.hasAdminClaim(user),
                    builder: (context, access) {
                      if (access.connectionState != ConnectionState.done ||
                          access.data != true) {
                        return const SizedBox.shrink();
                      }
                      return _profileItem(
                        context,
                        Icons.admin_panel_settings,
                        'Админ панель',
                        onTap: () async {
                          final allowed = await AuthService.hasAdminClaim(user);
                          if (!context.mounted || !allowed) return;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AdminScreen(),
                            ),
                          );
                        },
                      );
                    },
                  ),

              ],
            ),
          );
        },
      ),
    );
  }

  Widget _profileItem(
    BuildContext context,
    IconData icon,
    String title, {
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 12,
      ),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          onTap: onTap,

          borderRadius:
              BorderRadius.circular(16),

          child: Container(
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius:
                  BorderRadius.circular(16),

              border: Border.all(
                color:
                    const Color(0xFFD4B483),
              ),
            ),

            child: Row(
              children: [

                Icon(
                  icon,
                  color:
                      const Color(0xFF8B6A43),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    title,

                    style: const TextStyle(
                      fontSize: 16,
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}