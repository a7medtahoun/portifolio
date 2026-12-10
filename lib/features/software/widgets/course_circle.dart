import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/course_track.dart';

class CourseCircle extends StatefulWidget {
  const CourseCircle({
    super.key,
    required this.course,
    required this.size,
    required this.onTap,
  });

  final Course course;
  final double size;
  final VoidCallback onTap;

  @override
  State<CourseCircle> createState() => _CourseCircleState();
}

class _CourseCircleState extends State<CourseCircle> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final c = widget.course;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _hovered ? 1.12 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: s,
            height: s,
            padding: EdgeInsets.all(s * 0.1),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [AppColors.brown, AppColors.charcoal],
              ),
              border: Border.all(
                color: _hovered
                    ? AppColors.fire
                    : Colors.white.withValues(alpha: 0.16),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.fire.withValues(alpha: _hovered ? 0.55 : 0.2),
                  blurRadius: _hovered ? 30 : 16,
                ),
              ],
            ),
            child: Center(
              // لو الاسم طويل بيصغر جوه الدايرة بدل ما يطلع بره
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  width: s * 0.74,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(c.number,
                          style: AppTextStyles.courseNumber()
                              .copyWith(fontSize: s * 0.15)),
                      SizedBox(height: s * 0.02),
                      Text(c.name,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.courseName()
                              .copyWith(fontSize: s * 0.13)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}