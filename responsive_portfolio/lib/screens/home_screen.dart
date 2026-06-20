import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/resume_data.dart';
import '../services/storage_service.dart';
import 'edit_resume_screen.dart';
import 'pdf_preview_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ResumeData? _resumeData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final data = await StorageService.loadResumeData();
    setState(() {
      _resumeData = data;
      _isLoading = false;
    });
  }

  void _navigateToEdit() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditResumeScreen(
          initialData: _resumeData ?? ResumeData.empty(),
        ),
      ),
    ).then((_) => _loadData()); // Refresh data on back
  }

  void _navigateToPdf() {
    if (_resumeData != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PdfPreviewScreen(resumeData: _resumeData!),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.teal)),
      );
    }

    final data = _resumeData!;
    final isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Smart Portfolio',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Theme.of(context).colorScheme.onBackground,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
            tooltip: 'Toggle Theme',
          ),
          IconButton(
            icon: const Icon(Icons.edit_note),
            onPressed: _navigateToEdit,
            tooltip: 'Edit Portfolio Info',
          ),
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: _navigateToPdf,
            tooltip: 'Generate Resume PDF',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: isWide ? _buildWideLayout(data) : _buildMobileLayout(data),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToPdf,
        label: const Text('Export PDF'),
        icon: const Icon(Icons.download),
        backgroundColor: Colors.teal[600],
        foregroundColor: Colors.white,
      ),
    );
  }

  // WIDE LAYOUT (Web / Desktop)
  Widget _buildWideLayout(ResumeData data) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Profile Card & Skills
        Expanded(
          flex: 2,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildProfileCard(data),
                const SizedBox(height: 24),
                _buildSkillsCard(data),
              ],
            ),
          ),
        ),
        // Right Column: Experience, Projects & Education
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(top: 24, bottom: 24, right: 24),
            child: Column(
              children: [
                _buildAboutCard(data),
                const SizedBox(height: 20),
                _buildProjectsList(data),
                const SizedBox(height: 20),
                _buildExperienceList(data),
                const SizedBox(height: 20),
                _buildEducationList(data),
                const SizedBox(height: 80), // Padding for FAB
              ],
            ),
          ),
        ),
      ],
    );
  }

  // MOBILE LAYOUT (Mobile Portrait)
  Widget _buildMobileLayout(ResumeData data) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildProfileCard(data),
          const SizedBox(height: 16),
          _buildAboutCard(data),
          const SizedBox(height: 16),
          _buildSkillsCard(data),
          const SizedBox(height: 16),
          _buildProjectsList(data),
          const SizedBox(height: 16),
          _buildExperienceList(data),
          const SizedBox(height: 16),
          _buildEducationList(data),
          const SizedBox(height: 80), // Padding for FAB
        ],
      ),
    );
  }

  // Profile Card Component
  Widget _buildProfileCard(ResumeData data) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.teal.shade300, width: 4),
              ),
              child: const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/profile.jpg'),
                backgroundColor: Colors.teal,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              data.personalDetails.name,
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              data.personalDetails.title,
              style: GoogleFonts.outfit(
                fontSize: 16,
                color: Colors.teal,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const Divider(height: 32),
            _buildContactRow(Icons.email, data.personalDetails.email),
            _buildContactRow(Icons.phone, data.personalDetails.phone),
            _buildContactRow(Icons.language, data.personalDetails.website),
            if (data.personalDetails.github.isNotEmpty)
              _buildContactRow(Icons.code, data.personalDetails.github),
            if (data.personalDetails.linkedin.isNotEmpty)
              _buildContactRow(Icons.work_outline, data.personalDetails.linkedin),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.teal),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.robotoMono(fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // About Me Card
  Widget _buildAboutCard(ResumeData data) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About Me',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              data.personalDetails.about,
              style: GoogleFonts.inter(fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  // Skills Card
  Widget _buildSkillsCard(ResumeData data) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Technical Skills',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 16),
            ...data.skills.map((skill) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          skill.name,
                          style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '${(skill.level * 100).toInt()}%',
                          style: GoogleFonts.robotoMono(color: Colors.teal),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: skill.level,
                        backgroundColor: Colors.grey.shade200,
                        color: Colors.teal,
                        minHeight: 6,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  // Projects List
  Widget _buildProjectsList(ResumeData data) {
    if (data.projects.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Text(
            'Featured Projects',
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...data.projects.map((proj) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                proj.title,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  Text(
                    proj.description,
                    style: GoogleFonts.inter(fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: proj.technologies.split(',').map((tech) {
                      return Chip(
                        label: Text(tech.trim()),
                        labelStyle: const TextStyle(fontSize: 11, color: Colors.teal),
                        padding: EdgeInsets.zero,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        backgroundColor: Colors.teal.shade50,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  // Experience List
  Widget _buildExperienceList(ResumeData data) {
    if (data.experience.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Text(
            'Work Experience',
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...data.experience.map((exp) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          exp.title,
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        exp.duration,
                        style: GoogleFonts.robotoMono(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    exp.company,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    exp.description,
                    style: GoogleFonts.inter(fontSize: 14),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  // Education List
  Widget _buildEducationList(ResumeData data) {
    if (data.education.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Text(
            'Education Background',
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...data.education.map((edu) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: const Icon(Icons.school, size: 36, color: Colors.teal),
              title: Text(
                edu.degree,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    edu.school,
                    style: GoogleFonts.inter(fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        edu.year,
                        style: GoogleFonts.robotoMono(fontSize: 12),
                      ),
                      if (edu.grade.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.teal.shade50,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            edu.grade,
                            style: GoogleFonts.robotoMono(
                              fontSize: 12,
                              color: Colors.teal.shade800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
