import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';
import 'data/deen_configs.dart';
import 'deen_hub_screen.dart';
import 'log_screen.dart';
import 'models/hub_item.dart';
import 'tasbeeh_screen.dart';

class DeenScreen extends StatelessWidget {
  const DeenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final b = DeenConfigs.baqarah;
    final r = DeenConfigs.ramadan;

    return DeenHubScreen(
      title: AppStrings.deenTitle,
      verse1: AppStrings.deenVerse1,
      verse2: AppStrings.deenVerse2,
      items: [
        HubItem(
          title: 'التسبيح',
          subtitle: 'صلاة واستغفار',
          icon: Icons.auto_awesome_rounded,
          pageBuilder: (_) => const TasbeehScreen(),
        ),
        HubItem(
          title: b.title,
          subtitle: b.subtitle,
          icon: b.icon,
          pageBuilder: (_) => LogScreen(config: b),
        ),
        HubItem(
          title: r.title,
          subtitle: r.subtitle,
          icon: r.icon,
          pageBuilder: (_) => LogScreen(config: r),
        ),
      ],
    );
  }
}