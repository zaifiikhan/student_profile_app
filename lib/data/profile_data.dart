import 'package:flutter/material.dart';

class ProfileData {
  static const String fullName = 'Muhammad Huzaifa';
  static const String title = 'Flutter Developer & App Development Intern';
  static const String university =
      'Kohat University of Science & Technology (KUST)';
  static const String degree = 'BS Computer Science';
  static const String semester = '8th Semester (Completed)';
  static const String location = 'Islamabad, Pakistan';
  static const String shortBio =
      'Fresh BS Computer Science graduate from KUST and App Development '
      'intern at Devixo Solutions. I build cross-platform mobile apps '
      'with Flutter and Dart, and I also work with Python for automation. '
      'I enjoy turning ideas into clean, fast and user-friendly apps.';
  static const String introduction =
      'Welcome to my student profile app. This app was built with Flutter '
      'as the Week 1 task of the Devixo Solutions App Development '
      'Internship. Explore my profile, skills, education, projects and '
      'contact details using the options below.';

  static const String email = 'mhuzair647@gmail.com';
  static const String phone = '+92 3109718305';
  static const String githubUrl = 'https://github.com/zaifiikhan';
  static const String linkedinUrl = 'https://www.linkedin.com/in/muhammad-huzaifa-3a28a01b0/';
  static const String portfolioUrl = 'https://huzaifa-portfolio-dcc.netlify.app/';

  static const List<Skill> skills = [
    Skill(name: 'Flutter', level: 'Intermediate', icon: Icons.phone_android),
    Skill(name: 'Dart', level: 'Intermediate', icon: Icons.code),
    Skill(name: 'Python', level: 'Intermediate', icon: Icons.terminal),
    Skill(name: 'Java', level: 'Basic', icon: Icons.coffee),
    Skill(name: 'Git & GitHub', level: 'Intermediate', icon: Icons.merge_type),
    Skill(name: 'Android Studio', level: 'Intermediate', icon: Icons.android),
    Skill(name: 'VS Code', level: 'Intermediate', icon: Icons.developer_mode),
    Skill(name: 'UI Design', level: 'Intermediate', icon: Icons.design_services),
  ];

  static const List<Project> projects = [
    Project(
      name: 'Foundora',
      description:
          'A mobile app project focused on discovering and exploring '
          'places and services through a clean, card-based interface.',
      technologies: ['Flutter', 'Dart', 'Material UI'],
      icon: Icons.explore,
    ),
    Project(
      name: 'Campus Kin',
      description:
          'A campus community app that helps students connect with each '
          'other, share updates and access campus resources in one place.',
      technologies: ['Flutter', 'Dart', 'REST API'],
      icon: Icons.school,
    ),
    Project(
      name: 'Lost and Found App',
      description:
          'An app where students can report lost items and search for '
          'found items on campus, with categories and contact details '
          'to return items to their owners.',
      technologies: ['Flutter', 'Dart', 'Material UI'],
      icon: Icons.search,
    ),
  ];
}

class Skill {
  final String name;
  final String level;
  final IconData icon;
  const Skill({required this.name, required this.level, required this.icon});
}

class Project {
  final String name;
  final String description;
  final List<String> technologies;
  final IconData icon;
  const Project({
    required this.name,
    required this.description,
    required this.technologies,
    required this.icon,
  });
}
