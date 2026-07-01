import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfService {
  static Future<void> generate(
    String name,
    String phone,
    String email,
    String skills,
    String template,
  ) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(name, style: pw.TextStyle(fontSize: 28)),
              pw.Text(phone),
              pw.Text(email),
              pw.SizedBox(height: 10),
              pw.Text("Skills: $skills"),
              pw.Text("Template: $template"),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (f) => pdf.save());
  }
}