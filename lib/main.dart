import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/user_profile.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(
    UserProfileAdapter(),
  );

  await Hive.openBox<UserProfile>(
    'profileBox',
  );

  final prefs = await SharedPreferences.getInstance();

  bool darkMode = prefs.getBool('darkMode') ?? false;

  String language = prefs.getString('language') ?? 'Português';

  runApp(
    MyApp(
      darkMode: darkMode,
      language: language,
    ),
  );
}

class MyApp extends StatefulWidget {
  final bool darkMode;

  final String language;

  const MyApp({
    super.key,
    required this.darkMode,
    required this.language,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool darkMode;

  late String language;

  @override
  void initState() {
    super.initState();

    darkMode = widget.darkMode;

    language = widget.language;
  }

  void changeTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(
      'darkMode',
      value,
    );

    setState(() {
      darkMode = value;
    });
  }

  void changeLanguage(String value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'language',
      value,
    );

    setState(() {
      language = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomeScreen(
        onThemeChanged: changeTheme,
        onLanguageChanged: changeLanguage,
        language: language,
      ),
    );
  }
}
