import 'package:flutter/material.dart';
import '../data/profile_data.dart';
import '../widgets/project_card.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Projects')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: ProfileData.projects.length,
        itemBuilder: (context, index) {
          return ProjectCard(project: ProfileData.projects[index]);
        },
      ),
    );
  }
}
