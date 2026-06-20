import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/resume_data.dart';

class PdfService {
  static Future<Uint8List> generateResumePdf(PdfPageFormat format, ResumeData data) async {
    final pdf = pw.Document();

    // Define styles
    final primaryColor = PdfColor.fromHex('#006D77'); // Deep Teal
    final secondaryColor = PdfColor.fromHex('#83C5BE'); // Light Teal
    final textColor = PdfColor.fromHex('#2B2D42'); // Dark Slate
    final lightGrey = PdfColor.fromHex('#EDF2F4');

    final titleStyle = pw.TextStyle(
      color: primaryColor,
      fontSize: 24,
      fontWeight: pw.FontWeight.bold,
    );

    final subtitleStyle = pw.TextStyle(
      color: secondaryColor,
      fontSize: 14,
      fontWeight: pw.FontWeight.bold,
    );

    final sectionHeaderStyle = pw.TextStyle(
      color: primaryColor,
      fontSize: 16,
      fontWeight: pw.FontWeight.bold,
    );

    final boldText = pw.TextStyle(
      color: textColor,
      fontSize: 10,
      fontWeight: pw.FontWeight.bold,
    );

    final regularText = pw.TextStyle(
      color: textColor,
      fontSize: 10,
    );

    final italicText = pw.TextStyle(
      color: textColor,
      fontSize: 9,
      fontStyle: pw.FontStyle.italic,
    );

    pdf.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // LEFT COLUMN (35% width): Contact & Skills
              pw.Expanded(
                flex: 3,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Header Block
                    pw.Text(data.personalDetails.name, style: titleStyle),
                    pw.SizedBox(height: 4),
                    pw.Text(data.personalDetails.title, style: subtitleStyle),
                    pw.SizedBox(height: 20),

                    // Contact Details
                    pw.Container(
                      decoration: pw.BoxDecoration(
                        border: pw.Border(left: pw.BorderSide(color: primaryColor, width: 2)),
                        color: lightGrey,
                      ),
                      padding: const pw.EdgeInsets.only(left: 8, top: 8, bottom: 8, right: 4),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text('CONTACT', style: boldText),
                          pw.SizedBox(height: 6),
                          pw.Text(data.personalDetails.phone, style: regularText),
                          pw.Text(data.personalDetails.email, style: regularText),
                          pw.Text(data.personalDetails.website, style: regularText),
                          if (data.personalDetails.github.isNotEmpty)
                            pw.Text('Git: ${data.personalDetails.github}', style: regularText),
                          if (data.personalDetails.linkedin.isNotEmpty)
                            pw.Text('In: ${data.personalDetails.linkedin}', style: regularText),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 20),

                    // Skills Section
                    pw.Text('SKILLS', style: sectionHeaderStyle),
                    pw.Divider(color: primaryColor, thickness: 1.5),
                    pw.SizedBox(height: 6),
                    ...data.skills.map((skill) {
                      return pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 6),
                        child: pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(skill.name, style: boldText),
                            pw.SizedBox(height: 3),
                            // Simple horizontal skill level representation using a Container
                            pw.Stack(
                              children: [
                                pw.Container(
                                  width: 120,
                                  height: 4,
                                  decoration: pw.BoxDecoration(
                                    color: lightGrey,
                                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(2)),
                                  ),
                                ),
                                pw.Container(
                                  width: 120 * skill.level,
                                  height: 4,
                                  decoration: pw.BoxDecoration(
                                    color: primaryColor,
                                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(2)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
              
              // Spacing between columns
              pw.VerticalDivider(color: lightGrey, width: 24, thickness: 1),

              // RIGHT COLUMN (65% width): Profile, Experience, Projects, Education
              pw.Expanded(
                flex: 6,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    // Profile/About
                    pw.Text('ABOUT ME', style: sectionHeaderStyle),
                    pw.Divider(color: primaryColor, thickness: 1.5),
                    pw.SizedBox(height: 6),
                    pw.Text(data.personalDetails.about, style: regularText),
                    pw.SizedBox(height: 20),

                    // Experience Section
                    if (data.experience.isNotEmpty) ...[
                      pw.Text('WORK EXPERIENCE', style: sectionHeaderStyle),
                      pw.Divider(color: primaryColor, thickness: 1.5),
                      pw.SizedBox(height: 6),
                      ...data.experience.map((exp) {
                        return pw.Padding(
                          padding: const pw.EdgeInsets.only(bottom: 12),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Text('${exp.title} - ${exp.company}', style: boldText),
                                  pw.Text(exp.duration, style: italicText),
                                ],
                              ),
                              pw.SizedBox(height: 3),
                              pw.Text(exp.description, style: regularText),
                            ],
                          ),
                        );
                      }).toList(),
                      pw.SizedBox(height: 8),
                    ],

                    // Projects Section
                    if (data.projects.isNotEmpty) ...[
                      pw.Text('PROJECTS', style: sectionHeaderStyle),
                      pw.Divider(color: primaryColor, thickness: 1.5),
                      pw.SizedBox(height: 6),
                      ...data.projects.map((proj) {
                        return pw.Padding(
                          padding: const pw.EdgeInsets.only(bottom: 10),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(proj.title, style: boldText),
                              pw.Text('Technologies: ${proj.technologies}', style: italicText),
                              pw.SizedBox(height: 3),
                              pw.Text(proj.description, style: regularText),
                            ],
                          ),
                        );
                      }).toList(),
                      pw.SizedBox(height: 8),
                    ],

                    // Education Section
                    if (data.education.isNotEmpty) ...[
                      pw.Text('EDUCATION', style: sectionHeaderStyle),
                      pw.Divider(color: primaryColor, thickness: 1.5),
                      pw.SizedBox(height: 6),
                      ...data.education.map((edu) {
                        return pw.Padding(
                          padding: const pw.EdgeInsets.only(bottom: 8),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Row(
                                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                                children: [
                                  pw.Text(edu.degree, style: boldText),
                                  pw.Text(edu.year, style: italicText),
                                ],
                              ),
                              pw.Text(edu.school, style: regularText),
                              if (edu.grade.isNotEmpty)
                                pw.Text('Result: ${edu.grade}', style: regularText),
                            ],
                          ),
                        );
                      }).toList(),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}
