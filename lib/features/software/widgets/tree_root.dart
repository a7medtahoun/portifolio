import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// دايرة الجذر: هندسة البرمجيات
class TreeRoot extends StatelessWidget {
  const TreeRoot({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.14),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.fire, AppColors.darkRed],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.fire.withValues(alpha: 0.55),
            blurRadius: size * 0.5,
          ),
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.account_tree_rounded, color: Colors.white, size: size * 0.24),
                SizedBox(height: size * 0.03),
                Text(AppStrings.softwareTitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.rootTitle().copyWith(fontSize: size * 0.17)),
              ],
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 800.ms)
        .scale(
          begin: const Offset(0.6, 0.6),
          end: const Offset(1, 1),
          duration: 900.ms,
          curve: Curves.easeOutBack,
        );
  }
}