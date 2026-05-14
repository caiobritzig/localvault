import 'package:flutter/material.dart';

import '../services/settings_service.dart';
import '../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  final Function(bool) onThemeChanged;

  final Function(String)? onLanguageChanged;

  const SettingsScreen({
    super.key,
    required this.onThemeChanged,
    this.onLanguageChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final SettingsService settingsService = SettingsService();

  final StorageService storageService = StorageService();

  bool darkMode = false;

  bool notifications = true;

  String language = 'Português';

  String token = '';

  @override
  void initState() {
    super.initState();

    loadSettings();
  }

  Future<void> loadSettings() async {
    darkMode = await settingsService.getTheme();

    notifications = await settingsService.getNotifications();

    language = await settingsService.getLanguage();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          language == 'English' ? 'Settings' : 'Configurações',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            SwitchListTile(
              title: Text(
                language == 'English' ? 'Dark Mode' : 'Modo Escuro',
              ),
              value: darkMode,
              onChanged: (value) async {
                setState(() {
                  darkMode = value;
                });

                await settingsService.saveTheme(value);

                widget.onThemeChanged(
                  value,
                );
              },
            ),
            DropdownButton<String>(
              value: language,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: 'Português',
                  child: Text(
                    'Português',
                  ),
                ),
                DropdownMenuItem(
                  value: 'English',
                  child: Text(
                    'English',
                  ),
                ),
              ],
              onChanged: (value) async {
                if (value != null) {
                  setState(() {
                    language = value;
                  });

                  await settingsService.saveLanguage(value);

                  widget.onLanguageChanged?.call(
                    value,
                  );
                }
              },
            ),
            SwitchListTile(
              title: Text(
                language == 'English' ? 'Notifications' : 'Notificações',
              ),
              value: notifications,
              onChanged: (value) async {
                setState(() {
                  notifications = value;
                });

                await settingsService.saveNotifications(value);
              },
            ),
            const SizedBox(height: 20),
            TextField(
              onChanged: (value) {
                token = value;
              },
              decoration: InputDecoration(
                labelText: language == 'English' ? 'Token' : 'Token',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await storageService.saveToken(token);

                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      language == 'English' ? 'Token saved' : 'Token salvo',
                    ),
                  ),
                );
              },
              child: Text(
                language == 'English' ? 'Save Token' : 'Salvar Token',
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                String? savedToken = await storageService.getToken();

                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      savedToken ??
                          (language == 'English' ? 'No token' : 'Sem token'),
                    ),
                  ),
                );
              },
              child: Text(
                language == 'English' ? 'Retrieve Token' : 'Recuperar Token',
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                await storageService.deleteToken();

                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      language == 'English'
                          ? 'Token deleted'
                          : 'Token removido',
                    ),
                  ),
                );
              },
              child: Text(
                language == 'English' ? 'Delete Token' : 'Excluir Token',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
