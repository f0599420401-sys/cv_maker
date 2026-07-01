import 'package:flutter/material.dart';
import '../services/pdf_service.dart';

class PreviewScreen extends StatelessWidget {
  final String name, phone, email, skills, template;
  final bool isArabic;

  const PreviewScreen({
    super.key,
    required this.name,
    required this.phone,
    required this.email,
    required this.skills,
    required this.template,
    required this.isArabic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Preview CV")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: const TextStyle(fontSize: 24)),
            Text(phone),
            Text(email),
            Text(skills),
            Text(template),

            const Spacer(),

            ElevatedButton(
              child: Text(isArabic ? "تحميل PDF" : "Download PDF"),
              onPressed: () {
                PdfService.generate(name, phone, email, skills, template);
              },
            )
          ],
        ),
      ),
    );
  }
}