import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pages/welcome_page.dart';
import 'pages/main_page.dart';
import 'package:timezone/data/latest.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //  Initialize timezone (required for notifications)
  tz.initializeTimeZones();

  //  Load saved preferences
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
  final isDarkMode = prefs.getBool("dark_mode") ?? false;

  runApp(FitApp(isLoggedIn: isLoggedIn, isDarkMode: isDarkMode));
}

class FitApp extends StatefulWidget {
  final bool isLoggedIn;
  final bool isDarkMode;

  const FitApp({
    required this.isLoggedIn,
    required this.isDarkMode,
    Key? key,
  }) : super(key: key);

  @override
  State<FitApp> createState() => _FitAppState();
}

class _FitAppState extends State<FitApp> {
  late bool _isDarkMode;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.isDarkMode;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fitness & Diet App',

      //  Add both themes without fontFamily
      theme: ThemeData.light().copyWith(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.white,
      ),
      darkTheme: ThemeData.dark().copyWith(
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.black,
      ),

      //  Switch based on saved setting
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      home: widget.isLoggedIn ? MainPage() : WelcomePage(),
    );
  }
}
