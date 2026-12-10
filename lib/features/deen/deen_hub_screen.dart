import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_routes.dart';
import '../../core/widgets/page_shell.dart';
import '../../core/widgets/word_reveal.dart';
import 'models/hub_item.dart';
import 'widgets/arch_card.dart';
import 'widgets/deen_background.dart';
import 'widgets/ornament_divider.dart';

class DeenHubScreen extends StatelessWidget {
  const DeenHubScreen({
    super.key,
    required this.title,
    required this.items,
    this.verse1,
    this.verse2,
  });

  final String title;
  final List<HubItem> items;
  final String? verse1;
  final String? verse2;

  static const int _step = 180;

  @override
  Widget build(BuildContext context) {
    return PageShell(
      background: const DeenBackground(),
      builder: (context, k, contentW) {
        final perRow = items.length <= 2 ? items.length : (contentW >= 640 ? 3 : 2);
        const gap = 18.0;
        final cardW = ((contentW - gap * (perRow - 1)) / perRow).clamp(150.0, 230.0);

        final verseStyle = AppTextStyles.pageVerse().copyWith(
          fontSize: 20 * k,
          shadows: [Shadow(color: AppColors.tan.withValues(alpha: 0.5), blurRadius: 14)],
        );
        final words1 = verse1?.split(' ').length ?? 0;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.pageTitle().copyWith(
                fontSize: 46 * k,
                shadows: [Shadow(color: AppColors.tan.withValues(alpha: 0.5), blurRadius: 22)],
              ),
            )
                .animate()
                .fadeIn(duration: 800.ms)
                .blur(begin: const Offset(12, 12), end: Offset.zero, duration: 800.ms)
                .slideY(begin: 0.3, end: 0, duration: 800.ms, curve: Curves.easeOutCubic),
            SizedBox(height: 8 * k),
            const OrnamentDivider(width: 170).animate(delay: 400.ms).fadeIn(duration: 600.ms),
            SizedBox(height: 14 * k),
            if (verse1 != null)
              WordReveal(text: verse1!, style: verseStyle, startMs: 700, stepMs: _step),
            if (verse2 != null) ...[
              SizedBox(height: 2 * k),
              WordReveal(
                text: verse2!,
                style: verseStyle,
                startMs: 700 + words1 * _step + 200,
                stepMs: _step,
              ),
            ],
            SizedBox(height: 28 * k),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Wrap(
                spacing: gap,
                runSpacing: gap,
                alignment: WrapAlignment.center,
                children: [
                  for (var i = 0; i < items.length; i++)
                    ArchCard(
                      title: items[i].title,
                      subtitle: items[i].subtitle,
                      icon: items[i].icon,
                      width: cardW,
                      k: k,
                      onTap: () => Navigator.of(context)
                          .push(AppRoutes.fade(items[i].pageBuilder(context))),
                    )
                        .animate(delay: (1500 + i * 220).ms)
                        .fadeIn(duration: 600.ms)
                        .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}