import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_routes.dart';
import '../../core/widgets/page_shell.dart';
import 'data/showcase_configs.dart';
import 'mobile_courses_screen.dart';
import 'showcase_screen.dart';
import 'widgets/hub_card.dart';

class MobileScreen extends StatelessWidget {
  const MobileScreen({super.key});

  void _go(BuildContext context, Widget page) =>
      Navigator.of(context).push(AppRoutes.fade(page));

  @override
  Widget build(BuildContext context) {
    return PageShell(
      builder: (context, k, contentW) {
        // 3 في صف على الشاشة العريضة، وعلى الموبايل 2 ثم 1 بالنص
        final perRow = contentW >= 640 ? 3 : 2;
        const gap = 16.0;
        final cardW = ((contentW - gap * (perRow - 1)) / perRow).clamp(140.0, 260.0);

        final cards = [
          (AppStrings.trainingsTitle, AppStrings.trainingsSub, Icons.work_history_rounded,
              () => _go(context, ShowcaseScreen(config: ShowcaseConfigs.trainings))),
          (AppStrings.coursesTitle, AppStrings.coursesSub, Icons.school_rounded,
              () => _go(context, const MobileCoursesScreen())),
          (AppStrings.mobProjectsTitle, AppStrings.mobProjectsSub, Icons.rocket_launch_rounded,
              () => _go(context, ShowcaseScreen(config: ShowcaseConfigs.projects))),
        ];

        return Column(
          children: [
            Text(AppStrings.mobileTitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.pageTitle().copyWith(fontSize: 40 * k))
                .animate()
                .fadeIn(duration: 800.ms)
                .blur(begin: const Offset(12, 12), end: Offset.zero, duration: 800.ms)
                .slideY(begin: 0.3, end: 0, duration: 800.ms, curve: Curves.easeOutCubic),
            SizedBox(height: 6 * k),
            Container(
              height: 2,
              width: 110 * k,
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.fire, AppColors.tan]),
              ),
            ).animate(delay: 400.ms).scaleX(begin: 0, end: 1, duration: 600.ms),
            SizedBox(height: 10 * k),
            Text(AppStrings.mobileHubSub,
                    style: AppTextStyles.cardSubtitle().copyWith(fontSize: 17 * k))
                .animate(delay: 600.ms)
                .fadeIn(duration: 600.ms),
            SizedBox(height: 32 * k),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Wrap(
                spacing: gap,
                runSpacing: gap,
                alignment: WrapAlignment.center,
                children: [
                  for (var i = 0; i < cards.length; i++)
                    SizedBox(
                      width: cardW,
                      child: HubCard(
                        title: cards[i].$1,
                        subtitle: cards[i].$2,
                        icon: cards[i].$3,
                        onTap: cards[i].$4,
                        k: k,
                      )
                          .animate(delay: (800 + i * 200).ms)
                          .fadeIn(duration: 600.ms)
                          .slideY(begin: 0.25, end: 0, curve: Curves.easeOutCubic),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}