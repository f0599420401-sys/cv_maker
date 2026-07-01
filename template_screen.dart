import 'package:flutter/material.dart';
import 'preview_screen.dart';

class TemplateScreen extends StatelessWidget {
  final String name, phone, email, skills;
  final bool isArabic;

  const TemplateScreen({
    super.key,
    required this.name,
    required this.phone,
    required this.email,
    required this.skills,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Templates")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _card(context, "Modern"),
          _card(context, "Simple"),
          _card(context, "Creative"),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, String title) {
    return Card(
      child: ListTile(
        title: Text(title),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PreviewScreen(
                name: name,
                phone: phone,
                email: email,
                skills: skills,
                template: title,
                isArabic: isArabic,
              ),
            ),
          );
        },
      ),
    );
  }
}