import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_diary/providers/post_provider.dart';
import 'package:smart_diary/screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => PostProvider(),
      child: const ShareNestApp(),
    ),
  );
}

class ShareNestApp extends StatefulWidget {
  const ShareNestApp({super.key});

  @override
  State<ShareNestApp> createState() => _ShareNestAppState();
}

class _ShareNestAppState extends State<ShareNestApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShareNest',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        primaryColor: const Color(0xFF2563EB),
        colorScheme: ColorScheme.light(
          primary: const Color(0xFF2563EB),
          secondary: const Color(0xFF14B8A6),
          // background: const Color(0xFFF8FAFC),
          surface: const Color(0xFFFFFFFF),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF3B82F6),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF3B82F6),
          secondary: const Color(0xFF2DD4BF),
          // background: const Color(0xFF020617),
          surface: const Color(0xFF0F172A),
        ),
      ),
      home: HomeScreen(toggleTheme: toggleTheme),
    );
  }
}
