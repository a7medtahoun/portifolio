import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
class AvatarBadge extends StatelessWidget {
const AvatarBadge({super.key, this.size = 150});

final double size;

  @override
  Widget build(BuildContext context) {


    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // هالة نار
          DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.fire.withValues(alpha: 0.5),
                  blurRadius: 60,
                  spreadRadius: 6,
                ),
              ],
            ),
            child: SizedBox.square(dimension: size),
          ),
          // حلقة بتلف
          DecoratedBox(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [AppColors.fire, AppColors.darkRed, AppColors.tan, AppColors.fire],
              ),
            ),
            child: SizedBox.square(dimension: size),
          ).animate(onPlay: (c) => c.repeat()).rotate(duration: 6.seconds),
          // الصورة
          Padding(
            padding: const EdgeInsets.all(5),
            child: ClipOval(
              child: Image.asset(
                'assets/images/visual.png',
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.35), // نركز على الوش
              ),
            ),
          ),
        ],
      ),
    )
        // طفو خفيف لفوق وتحت
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .moveY(begin: -6, end: 6, duration: 2400.ms, curve: Curves.easeInOut);
  }
}