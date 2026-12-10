import 'package:flutter/material.dart';

class BranchData {
  const BranchData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
}