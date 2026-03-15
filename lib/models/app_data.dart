import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class Project {
  final String title;
  final String category;
  final String year;
  final String description;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final List<String> tags;

  Project({
    required this.title,
    required this.category,
    required this.year,
    required this.description,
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
      category: "Flutter",
      year: "2024",
      description: "Application mobile de gestion de pharmacie.",
      icon: Icons.local_pharmacy,
      iconBg: const Color(0xFFE3F2FD),
      iconColor: AppTheme.primaryBlue,
      tags: ["Flutter", "Firebase"],
    ),

    Project(
      title: "Portfolio Mobile",
      category: "Flutter",
      year: "2024",
      description: "Application mobile portfolio personnelle.",
      icon: Icons.phone_android,
      iconBg: const Color(0xFFF3E5F5),
      iconColor: Colors.purple,
      tags: ["Flutter", "UI"],
    ),

    Project(
      title: "Site Web Portfolio",
      category: "Web",
      year: "2023",
      description: "Site web personnel pour présenter mes projets.",
      icon: Icons.web,
      iconBg: const Color(0xFFE8F5E9),
      iconColor: Colors.green,
      tags: ["HTML", "CSS"],
    ),

    Project(
      title: "Configuration Réseau",
      category: "Système",
      year: "2023",
      description: "Projet réseau avec VLAN et routage.",
      icon: Icons.hub,
      iconBg: const Color(0xFFE0F7FA),
      iconColor: Colors.teal,
      tags: ["Cisco", "VLAN"],
    ),
  ];
}