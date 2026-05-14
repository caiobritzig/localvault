import 'package:flutter/material.dart';

import 'settings_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  final Function(bool) onThemeChanged;

  final Function(String) onLanguageChanged;

  final String language;

  const HomeScreen({
    super.key,
    required this.onThemeChanged,
    required this.onLanguageChanged,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'LocalVault',
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text(
                language == 'English' ? 'Settings' : 'Configurações',
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SettingsScreen(
                      onThemeChanged: onThemeChanged,
                      onLanguageChanged: onLanguageChanged,
                    ),
                  ),
                );
              },
            ),
            ElevatedButton(
              child: Text(
                language == 'English' ? 'Profile' : 'Perfil',
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
