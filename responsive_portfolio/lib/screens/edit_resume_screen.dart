import 'package:flutter/material.dart';
import '../models/resume_data.dart';
import '../services/storage_service.dart';

class EditResumeScreen extends StatefulWidget {
  final ResumeData initialData;

  const EditResumeScreen({super.key, required this.initialData});

  @override
  State<EditResumeScreen> createState() => _EditResumeScreenState();
}

class _EditResumeScreenState extends State<EditResumeScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for Personal Details
  late TextEditingController _nameController;
  late TextEditingController _titleController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _websiteController;
  late TextEditingController _githubController;
  late TextEditingController _linkedinController;
  late TextEditingController _aboutController;

  // Local lists to manage dynamic sections
  late List<Education> _educationList;
  late List<Experience> _experienceList;
  late List<Project> _projectsList;
  late List<Skill> _skillsList;

  @override
  void initState() {
    super.initState();
    final pd = widget.initialData.personalDetails;
    _nameController = TextEditingController(text: pd.name);
    _titleController = TextEditingController(text: pd.title);
    _emailController = TextEditingController(text: pd.email);
    _phoneController = TextEditingController(text: pd.phone);
    _websiteController = TextEditingController(text: pd.website);
    _githubController = TextEditingController(text: pd.github);
    _linkedinController = TextEditingController(text: pd.linkedin);
    _aboutController = TextEditingController(text: pd.about);

    // Create mutable deep copies of the initial lists
    _educationList = List.from(widget.initialData.education);
    _experienceList = List.from(widget.initialData.experience);
    _projectsList = List.from(widget.initialData.projects);
    _skillsList = List.from(widget.initialData.skills);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _titleController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();
    _githubController.dispose();
    _linkedinController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  Future<void> _saveData() async {
    if (_formKey.currentState!.validate()) {
      final updatedData = ResumeData(
        personalDetails: PersonalDetails(
          name: _nameController.text,
          title: _titleController.text,
          email: _emailController.text,
          phone: _phoneController.text,
          website: _websiteController.text,
          github: _githubController.text,
          linkedin: _linkedinController.text,
          about: _aboutController.text,
        ),
        education: _educationList,
        experience: _experienceList,
        projects: _projectsList,
        skills: _skillsList,
      );

      await StorageService.saveResumeData(updatedData);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Portfolio details saved successfully!')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Edit Portfolio Details'),
          bottom: const TabBar(
            isScrollable: true,
            indicatorColor: Colors.teal,
            tabs: [
              Tab(icon: Icon(Icons.person), text: 'Personal'),
              Tab(icon: Icon(Icons.offline_bolt), text: 'Skills'),
              Tab(icon: Icon(Icons.folder_special), text: 'Projects'),
              Tab(icon: Icon(Icons.work), text: 'Experience'),
              Tab(icon: Icon(Icons.school), text: 'Education'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.save),
              onPressed: _saveData,
              tooltip: 'Save All Changes',
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Form(
          key: _formKey,
          child: TabBarView(
            children: [
              _buildPersonalTab(),
              _buildSkillsTab(),
              _buildProjectsTab(),
              _buildExperienceTab(),
              _buildEducationTab(),
            ],
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ElevatedButton.icon(
              onPressed: _saveData,
              icon: const Icon(Icons.check_circle),
              label: const Text('Save Portfolio & Go Back'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal[600],
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 1. PERSONAL DETAILS TAB
  Widget _buildPersonalTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildTextField(_nameController, 'Full Name', Icons.person, 'Name is required'),
          _buildTextField(_titleController, 'Professional Title', Icons.work_outline, 'Title is required'),
          _buildTextField(_emailController, 'Email Address', Icons.email, 'Email is required'),
          _buildTextField(_phoneController, 'Phone Number', Icons.phone, 'Phone is required'),
          _buildTextField(_websiteController, 'Website / Portfolio Link', Icons.language, null),
          _buildTextField(_githubController, 'GitHub Profile', Icons.code, null),
          _buildTextField(_linkedinController, 'LinkedIn Profile', Icons.link, null),
          _buildTextField(_aboutController, 'About / Professional Summary', Icons.description, 'Summary is required', maxLines: 4),
        ],
      ),
    );
  }

  // 2. SKILLS TAB
  Widget _buildSkillsTab() {
    return StatefulBuilder(
      builder: (context, setStateLocal) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Technical Skills', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    onPressed: () {
                      setStateLocal(() {
                        _skillsList.add(Skill(name: 'New Skill', level: 0.5));
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Skill'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal.shade50, foregroundColor: Colors.teal),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_skillsList.isEmpty)
                const Center(child: Text('No skills added yet. Click Add Skill to add one.'))
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _skillsList.length,
                  itemBuilder: (context, index) {
                    final skill = _skillsList[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    initialValue: skill.name,
                                    decoration: const InputDecoration(labelText: 'Skill Name', prefixIcon: Icon(Icons.bolt)),
                                    onChanged: (val) => skill.name = val,
                                    validator: (val) => val == null || val.isEmpty ? 'Skill name required' : null,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    setStateLocal(() {
                                      _skillsList.removeAt(index);
                                    });
                                  },
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Text('Proficiency Level:'),
                                Expanded(
                                  child: Slider(
                                    value: skill.level,
                                    min: 0.0,
                                    max: 1.0,
                                    divisions: 20,
                                    activeColor: Colors.teal,
                                    label: '${(skill.level * 100).toInt()}%',
                                    onChanged: (val) {
                                      setStateLocal(() {
                                        skill.level = val;
                                      });
                                    },
                                  ),
                                ),
                                Text('${(skill.level * 100).toInt()}%'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  // 3. PROJECTS TAB
  Widget _buildProjectsTab() {
    return StatefulBuilder(
      builder: (context, setStateLocal) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Projects', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    onPressed: () {
                      setStateLocal(() {
                        _projectsList.add(Project(title: '', technologies: '', description: ''));
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Project'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal.shade50, foregroundColor: Colors.teal),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_projectsList.isEmpty)
                const Center(child: Text('No projects added yet.'))
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _projectsList.length,
                  itemBuilder: (context, index) {
                    final proj = _projectsList[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Project #${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    setStateLocal(() {
                                      _projectsList.removeAt(index);
                                    });
                                  },
                                ),
                              ],
                            ),
                            TextFormField(
                              initialValue: proj.title,
                              decoration: const InputDecoration(labelText: 'Project Title', prefixIcon: Icon(Icons.folder)),
                              onChanged: (val) => proj.title = val,
                              validator: (val) => val == null || val.isEmpty ? 'Project title required' : null,
                            ),
                            TextFormField(
                              initialValue: proj.technologies,
                              decoration: const InputDecoration(labelText: 'Technologies (comma separated)', prefixIcon: Icon(Icons.code)),
                              onChanged: (val) => proj.technologies = val,
                              validator: (val) => val == null || val.isEmpty ? 'Technologies required' : null,
                            ),
                            TextFormField(
                              initialValue: proj.description,
                              decoration: const InputDecoration(labelText: 'Description', prefixIcon: Icon(Icons.description)),
                              maxLines: 2,
                              onChanged: (val) => proj.description = val,
                              validator: (val) => val == null || val.isEmpty ? 'Description required' : null,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  // 4. WORK EXPERIENCE TAB
  Widget _buildExperienceTab() {
    return StatefulBuilder(
      builder: (context, setStateLocal) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Work Experience', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    onPressed: () {
                      setStateLocal(() {
                        _experienceList.add(Experience(title: '', company: '', duration: '', description: ''));
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Experience'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal.shade50, foregroundColor: Colors.teal),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_experienceList.isEmpty)
                const Center(child: Text('No experience records added.'))
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _experienceList.length,
                  itemBuilder: (context, index) {
                    final exp = _experienceList[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Experience #${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    setStateLocal(() {
                                      _experienceList.removeAt(index);
                                    });
                                  },
                                ),
                              ],
                            ),
                            TextFormField(
                              initialValue: exp.title,
                              decoration: const InputDecoration(labelText: 'Job Title', prefixIcon: Icon(Icons.work)),
                              onChanged: (val) => exp.title = val,
                              validator: (val) => val == null || val.isEmpty ? 'Job title required' : null,
                            ),
                            TextFormField(
                              initialValue: exp.company,
                              decoration: const InputDecoration(labelText: 'Company Name', prefixIcon: Icon(Icons.business)),
                              onChanged: (val) => exp.company = val,
                              validator: (val) => val == null || val.isEmpty ? 'Company name required' : null,
                            ),
                            TextFormField(
                              initialValue: exp.duration,
                              decoration: const InputDecoration(labelText: 'Duration (e.g. 2023 - Present)', prefixIcon: Icon(Icons.calendar_today)),
                              onChanged: (val) => exp.duration = val,
                              validator: (val) => val == null || val.isEmpty ? 'Duration required' : null,
                            ),
                            TextFormField(
                              initialValue: exp.description,
                              decoration: const InputDecoration(labelText: 'Responsibilities/Details', prefixIcon: Icon(Icons.list)),
                              maxLines: 2,
                              onChanged: (val) => exp.description = val,
                              validator: (val) => val == null || val.isEmpty ? 'Description required' : null,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  // 5. EDUCATION TAB
  Widget _buildEducationTab() {
    return StatefulBuilder(
      builder: (context, setStateLocal) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Education', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    onPressed: () {
                      setStateLocal(() {
                        _educationList.add(Education(degree: '', school: '', year: '', grade: ''));
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Education'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal.shade50, foregroundColor: Colors.teal),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_educationList.isEmpty)
                const Center(child: Text('No education records added.'))
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _educationList.length,
                  itemBuilder: (context, index) {
                    final edu = _educationList[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Education #${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    setStateLocal(() {
                                      _educationList.removeAt(index);
                                    });
                                  },
                                ),
                              ],
                            ),
                            TextFormField(
                              initialValue: edu.degree,
                              decoration: const InputDecoration(labelText: 'Degree / Certificate', prefixIcon: Icon(Icons.school)),
                              onChanged: (val) => edu.degree = val,
                              validator: (val) => val == null || val.isEmpty ? 'Degree is required' : null,
                            ),
                            TextFormField(
                              initialValue: edu.school,
                              decoration: const InputDecoration(labelText: 'School / University', prefixIcon: Icon(Icons.account_balance)),
                              onChanged: (val) => edu.school = val,
                              validator: (val) => val == null || val.isEmpty ? 'School/University is required' : null,
                            ),
                            TextFormField(
                              initialValue: edu.year,
                              decoration: const InputDecoration(labelText: 'Year Range (e.g. 2018 - 2022)', prefixIcon: Icon(Icons.calendar_today)),
                              onChanged: (val) => edu.year = val,
                              validator: (val) => val == null || val.isEmpty ? 'Year is required' : null,
                            ),
                            TextFormField(
                              initialValue: edu.grade,
                              decoration: const InputDecoration(labelText: 'Grade / GPA / Division (Optional)', prefixIcon: Icon(Icons.assessment)),
                              onChanged: (val) => edu.grade = val,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  // Common Text Field Helper
  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon,
    String? validationMsg, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.teal),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Colors.teal, width: 2),
          ),
        ),
        maxLines: maxLines,
        validator: (val) {
          if (validationMsg != null && (val == null || val.trim().isEmpty)) {
            return validationMsg;
          }
          return null;
        },
      ),
    );
  }
}
