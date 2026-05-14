import 'package:shared_preferences/shared_preferences.dart';

class MigrationService {
  static const int currentVersion = 2;

  Future<void> migrate() async {
    final prefs = await SharedPreferences.getInstance();

    int savedVersion = prefs.getInt('data_version') ?? 1;

    if (savedVersion == 1) {
      String? oldName = prefs.getString('user_name');

      if (oldName != null) {
        await prefs.setString(
          'profile_name',
          oldName,
        );

        await prefs.remove(
          'user_name',
        );
      }

      await prefs.setInt(
        'data_version',
        currentVersion,
      );
    }
  }
}
