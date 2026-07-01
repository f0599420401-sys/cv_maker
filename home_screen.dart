import 'package:flutter/material.dart';
import '../utils/lang.dart';
import 'form_screen.dart';

class HomeScreen extends StatelessWidget {
  final bool isArabic;
  final VoidCallback toggleLang;

  const HomeScreen({
    super.key,
    required this.isArabic,
    required this.toggleLang,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Lang.title(isArabic)),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: toggleLang,
          )
        ],
      ),
      body: Center(
        child: ElevatedButton(
          child: Text(Lang.create(isArabic)),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => FormScreen(isArabic: isArabic),
              ),
            );
          },
        ),
      ),
    );
  }
}