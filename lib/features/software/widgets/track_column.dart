import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio/core/utils/app_routes.dart';
import 'package:portfolio/features/course/course_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/course_track.dart';
import 'course_circle.dart';

/// فرع واحد: عنوان المسار + دواير كورساته. [compact] للموبايل (الدواير في Wrap)
class TrackColumn extends StatelessWidget {
  const TrackColumn({
    super.key,
    required this.track,
    required this.index,
    required this.k,
    this.compact = false,
  });

  final CourseTrack track;
  final int index;
  final double k;
  final bool compact;

  double get _circle => (compact ? 84 : 72) * k;

  Widget _chip() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12 * k, vertical: 5 * k),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: AppColors.fire.withValues(alpha: 0.7)),
        color: AppColors.fire.withValues(alpha: 0.14),
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(track.icon, color: AppColors.tan, size: 15 * k),
              SizedBox(width: 6 * k),
              Text(track.title,
                  style: AppTextStyles.trackChip().copyWith(fontSize: 13 * k)),
            ],
          ),
        ),
      ),
    ).animate(delay: (1500 + index * 120).ms).fadeIn(duration: 600.ms).slideY(begin: 0.4, end: 0);
  }

  Widget _circleAt(BuildContext context,int row) {
    return CourseCircle(
    course: track.courses[row],
    size: _circle,
    onTap: () => Navigator.of(context).push(
      AppRoutes.fade(CourseScreen(course: track.courses[row])),
    ),
  )
        .animate(delay: (1800 + index * 120 + row * 160).ms)
        .fadeIn(duration: 600.ms)
        .scale(
          begin: const Offset(0.6, 0.6),
          end: const Offset(1, 1),
          duration: 600.ms,
          curve: Curves.easeOutBack,
        );
  }

  Widget _link() {
    return Container(
      width: 2,
      height: 8 * k,
      color: AppColors.tan.withValues(alpha: 0.6),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return Column(
        children: [
          _chip(),
          SizedBox(height: 12 * k),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 14,
            runSpacing: 14,
            children: [for (var i = 0; i < track.courses.length; i++) _circleAt(context, i)],
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _chip(),
        SizedBox(height: 8 * k),
        for (var i = 0; i < track.courses.length; i++) ...[
          if (i > 0) _link(),
          _circleAt(context, i),
        ],
      ],
    );
  }
}