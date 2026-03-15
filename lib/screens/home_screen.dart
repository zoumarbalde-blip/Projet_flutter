import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─── DATA ─────────────────────────────────────────

class Project {
  final String title;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final List<String> tags;

  Project({
    required this.title,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.tags,
  });
}

class AppData {
  static List<Project> projects = [
    Project(
      title: "Application Pharmacie",
      icon: Icons.local_pharmacy,
      iconBg: const Color(0xFFE3F2FD),
      iconColor: AppTheme.primaryBlue,
      tags: ["Flutter", "Firebase"],
    ),
    Project(
      title: "Gestion Étudiants",
      icon: Icons.school,
      iconBg: const Color(0xFFE8F5E9),
      iconColor: Colors.green,
      tags: ["Flutter", "SQL"],
    ),
    Project(
      title: "Portfolio Mobile",
      icon: Icons.phone_android,
      iconBg: const Color(0xFFFFF3E0),
      iconColor: Colors.orange,
      tags: ["Flutter", "UI"],
    ),
  ];
}

// ─── HOME SCREEN ─────────────────────────────────────────

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _HeroSection()),
          const SliverToBoxAdapter(child: _StatsSection()),
          const SliverToBoxAdapter(child: _AboutSection()),
          const SliverToBoxAdapter(child: _RecentProjects()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

// ─── HERO SECTION ─────────────────────────────────────────

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppTheme.heroGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Mon Portfolio',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 28),

              Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'IB',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Iboune Oumar Baldé',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Développeur Flutter & Mobile',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── STATS ─────────────────────────────────────────

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: const [
          _StatCard(number: "8+", label: "Projets"),
          SizedBox(width: 10),
          _StatCard(number: "2+", label: "Ans exp."),
          SizedBox(width: 10),
          _StatCard(number: "10+", label: "Technologies"),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String number;
  final String label;

  const _StatCard({required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.borderColor),
        ),
        child: Column(
          children: [
            Text(
              number,
              style: const TextStyle(
                color: AppTheme.primaryBlue,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: AppTheme.greyText,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── ABOUT ─────────────────────────────────────────

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _SectionTitle("À propos"),
          SizedBox(height: 12),
          Text(
            "Passionné par le développement mobile et les nouvelles technologies. "
            "Je crée des applications Flutter performantes et modernes.",
            style: TextStyle(
              color: AppTheme.bodyText,
              fontSize: 13,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── RECENT PROJECTS ─────────────────────────────────────────

class _RecentProjects extends StatelessWidget {
  const _RecentProjects();

  @override
  Widget build(BuildContext context) {
    final recent = AppData.projects;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle("Projets récents"),
          const SizedBox(height: 12),
          ...recent.map((project) => _HomeProjectCard(project: project)),
        ],
      ),
    );
  }
}

class _HomeProjectCard extends StatelessWidget {
  final Project project;

  const _HomeProjectCard({required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: project.iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(project.icon, color: project.iconColor),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Text(
              project.title,
              style: const TextStyle(
                color: AppTheme.darkText,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── TITLE ─────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: AppTheme.darkText,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}