import 'package:flutter/material.dart';
import 'data/deen_configs.dart';
import 'deen_hub_screen.dart';
import 'log_screen.dart';
import 'models/hub_item.dart';

class TasbeehScreen extends StatelessWidget {
  const TasbeehScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = DeenConfigs.salawat;
    final i = DeenConfigs.istighfar;

    return DeenHubScreen(
      title: 'التسبيح',
      verse1: 'فَاذْكُرُونِي أَذْكُرْكُمْ',
      items: [
        HubItem(
          title: s.title,
          subtitle: s.subtitle,
          icon: s.icon,
          pageBuilder: (_) => LogScreen(config: s),
        ),
        HubItem(
          title: i.title,
          subtitle: i.subtitle,
          icon: i.icon,
          pageBuilder: (_) => LogScreen(config: i),
        ),
      ],
    );
  }
}