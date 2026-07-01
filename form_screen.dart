import 'package:flutter/material.dart';
import 'template_screen.dart';

class FormScreen extends StatefulWidget {
  final bool isArabic;

  const FormScreen({super.key, required this.isArabic});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final name = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final skills = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isArabic ? "إدخال البيانات" : "Enter Data"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: phone, decoration: const InputDecoration(labelText: "Phone")),
            TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: skills, decoration: const InputDecoration(labelText: "Skills")),

            const SizedBox(height: 20),

            ElevatedButton(
              child: Text(widget.isArabic ? "التالي" : "Next"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TemplateScreen(
                      name: name.text,
                      phone: phone.text,
                      email: email.text,
                      skills: skills.text,
                      isArabic: widget.isArabic,
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}