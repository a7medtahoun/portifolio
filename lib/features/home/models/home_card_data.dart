import 'package:flutter/material.dart';

class HomeCardData {
  const HomeCardData({
    required this.title,
    required this.subtitle,
    required this.verseLine1,
    required this.verseLine2,
    required this.icon,
    required this.gradient,
    required this.glow,
  });

  final String title;
  final String subtitle;
  final String verseLine1;
  final String verseLine2;
  final IconData icon;
  final Gradient gradient;
  final Color glow;
}