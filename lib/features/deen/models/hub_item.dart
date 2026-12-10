import 'package:flutter/material.dart';

class HubItem {
  const HubItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.pageBuilder,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final WidgetBuilder pageBuilder;
}