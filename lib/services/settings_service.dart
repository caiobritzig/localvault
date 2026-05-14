import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  Future<void> saveTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      'darkMode',
      value,
    );
  }

  Future<bool> getTheme() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(
          'darkMode',
        ) ??
        false;
  }

  Future<void> saveLanguage(
    String language,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'language',
      language,
    );
  }

  Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(
          'language',
        ) ??
        'Português';
  }

  Future<void> saveNotifications(
    bool value,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      'notifications',
      value,
    );
  }

  Future<bool> getNotifications() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool(
          'notifications',
        ) ??
        true;
  }
}
