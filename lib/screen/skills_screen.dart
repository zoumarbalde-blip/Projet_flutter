import 'package:flutter/material.dart';

class Skill {
  final String name;
  final String category;
  final double level;
  final Color color;

  Skill({
    required this.name,
    required this.category,
    required this.level,
    required this.color,
  });
}

class AppData {
  static List<Skill> skills = [

    // Mobile
    Skill(
      name: "Flutter",
      category: "Mobile",
      level: 0.85,
      color: Colors.blue,
    ),
    Skill(
      name: "Dart",
      category: "Mobile",
      level: 0.80,
      color: Colors.lightBlue,
    ),

    // Programmation
    Skill(
      name: "Python",
      category: "Programmation",
      level: 0.75,
      color: Colors.green,
    ),
    Skill(
      name: "JavaScript",
      category: "Programmation",
      level: 0.70,
      color: Colors.orange,
    ),

    // Système
    Skill(
      name: "Linux",
      category: "Système",
      level: 0.80,
      color: Colors.red,
    ),
    Skill(
      name: "SQL",
      category: "Système",
      level: 0.70,
      color: Colors.purple,
    ),
  ];
}