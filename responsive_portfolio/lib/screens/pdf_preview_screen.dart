import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import '../models/resume_data.dart';
import '../services/pdf_service.dart';

class PdfPreviewScreen extends StatelessWidget {
  final ResumeData resumeData;

  const PdfPreviewScreen({super.key, required this.resumeData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume PDF Preview'),
        backgroundColor: Colors.teal[700],
        foregroundColor: Colors.white,
      ),
      body: PdfPreview(
        build: (format) => PdfService.generateResumePdf(format, resumeData),
        allowPrinting: true,
        allowSharing: true,
        canChangePageFormat: true,
        initialPageFormat: PdfPageFormat.a4,
        loadingWidget: const Center(
          child: CircularProgressIndicator(color: Colors.teal),
        ),
        pdfFileName: '${resumeData.personalDetails.name.replaceAll(' ', '_')}_Resume.pdf',
      ),
    );
  }
}
