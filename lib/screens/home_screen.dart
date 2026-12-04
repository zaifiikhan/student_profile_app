import 'package:flutter/material.dart';
import '../data/profile_data.dart';
import '../theme/app_theme.dart';
import '../widgets/section_title.dart';
import 'skills_screen.dart';
import 'education_screen.dart';

class HomeScreen extends StatelessWidget {
  final void Function(int) onTabChange;
  const HomeScreen({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _headerCard(),
            const SectionTitle(title: 'Introduction', icon: Icons.info_outline),
            const Text(
              ProfileData.introduction,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: AppColors.textLight,
              ),
            ),
            const SectionTitle(title: 'Explore', icon: Icons.explore),
            _exploreGrid(context),
            const SectionTitle(title: 'Highlights', icon: Icons.star_outline),
            _highlightsRow(),
          ],
        ),
      ),
    );
  }

  Widget _headerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.accent],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 46,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 42,
              backgroundImage: const AssetImage('assets/images/profile.jpg'),
              backgroundColor: AppColors.primary.withValues(alpha: 0.15),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            ProfileData.fullName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            ProfileData.title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: const [
              _HeaderChip(icon: Icons.school, label: 'KUST'),
              _HeaderChip(icon: Icons.location_on, label: ProfileData.location),
            ],
          ),
        ],
      ),
    );
  }

  Widget _exploreGrid(BuildContext context) {
    final items = <_ExploreItem>[
      _ExploreItem(Icons.person, 'My Profile', () => onTabChange(1)),
      _ExploreItem(Icons.code, 'Skills', () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SkillsScreen()),
        );
      }),
      _ExploreItem(Icons.school, 'Education', () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const EducationScreen()),
        );
      }),
      _ExploreItem(Icons.work, 'Projects', () => onTabChange(2)),
      _ExploreItem(Icons.contact_mail, 'Contact', () => onTabChange(3)),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.45,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return Card(
              margin: EdgeInsets.zero,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: item.onTap,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.icon, size: 28, color: AppColors.primary),
                    const SizedBox(height: 8),
                    Text(
                      item.label,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _highlightsRow() {
    return Row(
      children: const [
        Expanded(
          child: _HighlightCard(value: '3+', label: 'Projects'),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _HighlightCard(value: '8', label: 'Skills'),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _HighlightCard(value: '2026', label: 'Graduating'),
        ),
      ],
    );
  }
}

class _HeaderChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _HeaderChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.white),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(fontSize: 11.5, color: Colors.white)),
        ],
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  final String value;
  final String label;
  const _HighlightCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 11.5, color: AppColors.textLight),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExploreItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ExploreItem(this.icon, this.label, this.onTap);
}
