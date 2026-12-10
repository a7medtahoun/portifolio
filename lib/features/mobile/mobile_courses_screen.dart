import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/page_shell.dart';
import 'data/mobile_courses.dart';
import 'widgets/mobile_course_card.dart';

class MobileCoursesScreen extends StatelessWidget {
  const MobileCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      builder: (context, k, contentW) {
        final cardW = contentW >= 640 ? (contentW - 16) / 2 : contentW;

        return Column(
          children: [
            Icon(Icons.school_rounded, color: AppColors.tan, size: 34 * k),
            SizedBox(height: 6 * k),
            Text(AppStrings.coursesTitle,
                style: AppTextStyles.pageTitle().copyWith(fontSize: 42 * k)),
            SizedBox(height: 4 * k),
            Text(AppStrings.myCourses,
                style: AppTextStyles.cardSubtitle().copyWith(fontSize: 16 * k)),
            SizedBox(height: 26 * k),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  for (final c in MobileCourses.all)
                    SizedBox(width: cardW, child: MobileCourseCard(course: c, k: k)),
                ],
              ),
            ),
          ],
        ).animate().fadeIn(duration: 600.ms);
      },
    );
  }
}