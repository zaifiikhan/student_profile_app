import 'package:flutter/material.dart';
import '../data/profile_data.dart';
import '../widgets/contact_tile.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            ContactTile(
              icon: Icons.email,
              label: 'Email',
              value: ProfileData.email,
              url: 'mailto:${ProfileData.email}',
            ),
            ContactTile(
              icon: Icons.phone,
              label: 'Phone',
              value: ProfileData.phone,
              url: 'tel:${ProfileData.phone}',
            ),
            ContactTile(
              icon: Icons.location_on,
              label: 'Location',
              value: ProfileData.location,
            ),
            ContactTile(
              icon: Icons.code,
              label: 'GitHub',
              value: ProfileData.githubUrl,
              url: ProfileData.githubUrl,
            ),
            ContactTile(
              icon: Icons.business_center,
              label: 'LinkedIn',
              value: ProfileData.linkedinUrl,
              url: ProfileData.linkedinUrl,
            ),
            ContactTile(
              icon: Icons.language,
              label: 'Portfolio',
              value: ProfileData.portfolioUrl,
              url: ProfileData.portfolioUrl,
            ),
          ],
        ),
      ),
    );
  }
}
