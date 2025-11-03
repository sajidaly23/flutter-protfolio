import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

void main() => runApp(const ResumePdfApp());

class ResumePdfApp extends StatelessWidget {
  const ResumePdfApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resume PDF',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<Uint8List> _generatePdf(PdfPageFormat format) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        pageFormat: format,
        build: (pw.Context ctx) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Raees Sajid Ali', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 8),
              pw.Text('BSCS Student - Gilgit, Pakistan'),
              pw.SizedBox(height: 12),
              pw.Text('Skills: Flutter, Dart, Firebase, Git, UI/UX, HTML/CSS'),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resume PDF')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Generate PDF'),
          onPressed: () {
            Printing.layoutPdf(onLayout: _generatePdf);
          },
        ),
      ),
    );
  }
}
