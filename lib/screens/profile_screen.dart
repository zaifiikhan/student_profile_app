import 'package:flutter/material.dart';
import '../data/profile_data.dart';
import '../theme/app_theme.dart';
import '../widgets/info_row.dart';
import '../widgets/section_title.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 52,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                    child: CircleAvatar(
                      radius: 48,
                      backgroundImage:
                          const AssetImage('assets/images/profile.jpg'),
                      backgroundColor:
                          AppColors.primary.withValues(alpha: 0.15),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    ProfileData.fullName,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    ProfileData.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.5, color: AppColors.textLight),
                  ),
                ],
              ),
            ),
            const SectionTitle(title: 'Personal & Academic Info', icon: Icons.badge),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: const [
                    InfoRow(icon: Icons.person, label: 'Full Name', value: ProfileData.fullName),
                    Divider(height: 1),
                    InfoRow(icon: Icons.school, label: 'University', value: ProfileData.university),
                    Divider(height: 1),
                    InfoRow(icon: Icons.menu_book, label: 'Degree', value: ProfileData.degree),
                    Divider(height: 1),
                    InfoRow(icon: Icons.timeline, label: 'Semester', value: ProfileData.semester),
                    Divider(height: 1),
                    InfoRow(icon: Icons.location_on, label: 'Location', value: ProfileData.location),
                  ],
                ),
              ),
            ),
            const SectionTitle(title: 'Short Bio', icon: Icons.description),
            Card(
              margin: EdgeInsets.zero,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  ProfileData.shortBio,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.55,
                    color: AppColors.textLight,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
