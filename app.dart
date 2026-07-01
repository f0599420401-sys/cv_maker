import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class CVApp extends StatefulWidget {
  const CVApp({super.key});

  @override
  State<CVApp> createState() => _CVAppState();
}

class _CVAppState extends State<CVApp> {
  bool isArabic = true;

  void toggleLang() {
    setState(() => isArabic = !isArabic);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(
        isArabic: isArabic,
        toggleLang: toggleLang,
      ),
    );
  }
}