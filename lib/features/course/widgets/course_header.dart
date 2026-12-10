import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../software/models/course_track.dart';

class CourseHeader extends StatelessWidget {
  const CourseHeader({
    super.key,
    required this.course,
    required this.totalVideos,
    required this.totalEntries,
    required this.k,
  });

  final Course course;
  final int totalVideos;
  final int totalEntries;
  final double k;

  Widget _stat(String value, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16 * k, vertical: 6 * k),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: AppColors.fire.withValues(alpha: 0.7)),
        color: AppColors.fire.withValues(alpha: 0.12),
      ),
      child: Text('$value $label',
          style: AppTextStyles.entryTitle().copyWith(fontSize: 15 * k)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(course.number,
            style: AppTextStyles.courseNumber().copyWith(fontSize: 18 * k)),
        SizedBox(height: 4 * k),
        Text(course.name,
            textAlign: TextAlign.center,
            style: AppTextStyles.courseName().copyWith(fontSize: 30 * k)),
        SizedBox(height: 10 * k),
        Container(
          height: 2,
          width: 90 * k,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.fire, AppColors.tan]),
          ),
        ),
        SizedBox(height: 14 * k),
        Directionality(
          textDirection: TextDirection.rtl,
          child: Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              _stat('$totalVideos', AppStrings.totalVideos),
              _stat('$totalEntries', AppStrings.totalEntries),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(duration: 700.ms).slideY(begin: 0.2, end: 0);
  }
}