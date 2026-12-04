import 'package:flutter/material.dart';
import '../widgets/info_row.dart';
import '../widgets/section_title.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Education')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(title: 'Degree Program', icon: Icons.school),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: const [
                    InfoRow(icon: Icons.menu_book, label: 'Degree', value: 'BS Computer Science'),
                    Divider(height: 1),
                    InfoRow(icon: Icons.school, label: 'University', value: 'Kohat University of Science & Technology (KUST)'),
                    Divider(height: 1),
                    InfoRow(icon: Icons.calendar_today, label: 'Start Year', value: '2022'),
                    Divider(height: 1),
                    InfoRow(icon: Icons.event_available, label: 'Expected Graduation', value: '2026'),
                    Divider(height: 1),
                    InfoRow(icon: Icons.timeline, label: 'Current Semester', value: '8th Semester (Completed)'),
                  ],
                ),
              ),
            ),
            const SectionTitle(title: 'Diploma', icon: Icons.workspace_premium),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: const [
                    InfoRow(icon: Icons.menu_book, label: 'Diploma', value: 'Diploma in Information Technology (DIT)'),
                    Divider(height: 1),
                    InfoRow(icon: Icons.school, label: 'Institute', value: 'Faran Educational Complex, Kohat'),
                    Divider(height: 1),
                    InfoRow(icon: Icons.calendar_today, label: 'Duration', value: '2022 - 2023'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
