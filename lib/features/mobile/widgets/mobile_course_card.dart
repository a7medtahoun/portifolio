import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/glass_card.dart';
import '../models/mobile_course.dart';

class MobileCourseCard extends StatelessWidget {
  const MobileCourseCard({super.key, required this.course, required this.k});

  final MobileCourse course;
  final double k;

  Widget _chip(String text, {bool strong = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12 * k, vertical: 4 * k),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(
          color: strong ? AppColors.fire : AppColors.tan.withValues(alpha: 0.6),
        ),
        color: (strong ? AppColors.fire : AppColors.tan).withValues(alpha: 0.12),
      ),
      child: Text(text, style: AppTextStyles.entryTitle().copyWith(fontSize: 13 * k)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      k: k,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _chip(course.platform, strong: true),
          SizedBox(height: 12 * k),
          Text(course.title,
              style: AppTextStyles.entryTitle().copyWith(fontSize: 22 * k)),
          if (course.instructor.isNotEmpty) ...[
            SizedBox(height: 4 * k),
            Text(course.instructor,
                style: AppTextStyles.entryBody().copyWith(fontSize: 16 * k)),
          ],
          if (course.tags.isNotEmpty) ...[
            SizedBox(height: 12 * k),
            Wrap(
              spacing: 8 * k,
              runSpacing: 8 * k,
              children: [for (final t in course.tags) _chip(t)],
            ),
          ],
        ],
      ),
    );
  }
}