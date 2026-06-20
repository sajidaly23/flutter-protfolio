class ResumeData {
  PersonalDetails personalDetails;
  List<Education> education;
  List<Experience> experience;
  List<Project> projects;
  List<Skill> skills;

  ResumeData({
    required this.personalDetails,
    required this.education,
    required this.experience,
    required this.projects,
    required this.skills,
  });

  factory ResumeData.empty() {
    return ResumeData(
      personalDetails: PersonalDetails(
        name: 'Raees Sajid Ali',
        title: 'Flutter Developer & BSCS Student',
        email: 'sajidali@example.com',
        phone: '+92 300 1234567',
        website: 'sajidali.dev',
        github: 'github.com/sajidaly23',
        linkedin: 'linkedin.com/in/sajidali',
        about: 'Highly motivated BSCS student and passionate Flutter developer with experience in building responsive mobile and web applications. Skilled in Dart, Firebase, and creating beautiful user interfaces.',
      ),
      education: [
        Education(
          degree: 'Bachelor of Science in Computer Science (BSCS)',
          school: 'Karakoram International University (KIU)',
          year: '2022 - Present',
          grade: '3.6 CGPA',
        ),
        Education(
          degree: 'Intermediate in Pre-Engineering',
          school: 'Govt. Degree College Gilgit',
          year: '2020 - 2022',
          grade: 'A Grade',
        ),
      ],
      experience: [
        Experience(
          title: 'Mobile App Developer Intern',
          company: 'Tech Solutions PK',
          duration: 'June 2025 - August 2025',
          description: 'Developed and optimized client-facing Flutter apps. Integrated REST APIs, managed local state, and improved app performance by 25%. Worked closely with UI/UX designers to implement clean layouts.',
        ),
      ],
      projects: [
        Project(
          title: 'LearnHub - Educational Platform',
          technologies: 'Flutter, Firebase, Provider',
          description: 'A mobile learning app offering courses, quiz challenges, and performance tracking. Features real-time sync and push notifications.',
        ),
        Project(
          title: 'IMX - Task Manager',
          technologies: 'Flutter, SQLite, Bloc',
          description: 'A personal productivity and task scheduling application featuring offline capability, localized reminders, and custom priority grouping.',
        ),
      ],
      skills: [
        Skill(name: 'Flutter & Dart', level: 0.90),
        Skill(name: 'Firebase Integration', level: 0.85),
        Skill(name: 'REST API Integration', level: 0.80),
        Skill(name: 'UI/UX & Responsiveness', level: 0.95),
        Skill(name: 'Git & Collaboration', level: 0.85),
      ],
    );
  }

  factory ResumeData.fromJson(Map<String, dynamic> json) {
    return ResumeData(
      personalDetails: PersonalDetails.fromJson(json['personalDetails'] ?? {}),
      education: (json['education'] as List? ?? [])
          .map((e) => Education.fromJson(e))
          .toList(),
      experience: (json['experience'] as List? ?? [])
          .map((e) => Experience.fromJson(e))
          .toList(),
      projects: (json['projects'] as List? ?? [])
          .map((e) => Project.fromJson(e))
          .toList(),
      skills: (json['skills'] as List? ?? [])
          .map((e) => Skill.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personalDetails': personalDetails.toJson(),
      'education': education.map((e) => e.toJson()).toList(),
      'experience': experience.map((e) => e.toJson()).toList(),
      'projects': projects.map((e) => e.toJson()).toList(),
      'skills': skills.map((e) => e.toJson()).toList(),
    };
  }
}

class PersonalDetails {
  String name;
  String title;
  String email;
  String phone;
  String website;
  String github;
  String linkedin;
  String about;

  PersonalDetails({
    required this.name,
    required this.title,
    required this.email,
    required this.phone,
    required this.website,
    required this.github,
    required this.linkedin,
    required this.about,
  });

  factory PersonalDetails.fromJson(Map<String, dynamic> json) {
    return PersonalDetails(
      name: json['name'] ?? '',
      title: json['title'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      website: json['website'] ?? '',
      github: json['github'] ?? '',
      linkedin: json['linkedin'] ?? '',
      about: json['about'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'title': title,
      'email': email,
      'phone': phone,
      'website': website,
      'github': github,
      'linkedin': linkedin,
      'about': about,
    };
  }
}

class Education {
  String degree;
  String school;
  String year;
  String grade;

  Education({
    required this.degree,
    required this.school,
    required this.year,
    required this.grade,
  });

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      degree: json['degree'] ?? '',
      school: json['school'] ?? '',
      year: json['year'] ?? '',
      grade: json['grade'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'degree': degree,
      'school': school,
      'year': year,
      'grade': grade,
    };
  }
}

class Experience {
  String title;
  String company;
  String duration;
  String description;

  Experience({
    required this.title,
    required this.company,
    required this.duration,
    required this.description,
  });

  factory Experience.fromJson(Map<String, dynamic> json) {
    return Experience(
      title: json['title'] ?? '',
      company: json['company'] ?? '',
      duration: json['duration'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'company': company,
      'duration': duration,
      'description': description,
    };
  }
}

class Project {
  String title;
  String technologies;
  String description;

  Project({
    required this.title,
    required this.technologies,
    required this.description,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      title: json['title'] ?? '',
      technologies: json['technologies'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'technologies': technologies,
      'description': description,
    };
  }
}

class Skill {
  String name;
  double level; // 0.0 to 1.0

  Skill({
    required this.name,
    required this.level,
  });

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      name: json['name'] ?? '',
      level: (json['level'] as num?)?.toDouble() ?? 0.5,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'level': level,
    };
  }
}
