import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/word_reveal.dart';

class DunyaHeader extends StatelessWidget {
  const DunyaHeader({super.key, required this.k});

  /// معامل الحجم حسب الشاشة
  final double k;

  static const int _step = 200;

  @override
  Widget build(BuildContext context) {
    final verse = AppTextStyles.pageVerse().copyWith(fontSize: 24 * k);
    final words1 = AppStrings.dunyaVerse1.split(' ').length;
    final line2Start = 900 + words1 * _step + 250;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(AppStrings.dunyaTitle,
                style: AppTextStyles.pageTitle().copyWith(fontSize: 60 * k))
            .animate()
            .fadeIn(duration: 900.ms)
            .blur(begin: const Offset(14, 14), end: Offset.zero, duration: 900.ms)
            .slideY(begin: 0.3, end: 0, duration: 900.ms, curve: Curves.easeOutCubic),
        SizedBox(height: 6 * k),
        Container(
          height: 2,
          width: 110 * k,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [AppColors.fire, AppColors.tan]),
          ),
        ).animate(delay: 500.ms).scaleX(
              begin: 0,
              end: 1,
              duration: 700.ms,
              curve: Curves.easeOutCubic,
            ),
        SizedBox(height: 16 * k),
        WordReveal(text: AppStrings.dunyaVerse1, style: verse, startMs: 900, stepMs: _step),
        SizedBox(height: 4 * k),
        WordReveal(text: AppStrings.dunyaVerse2, style: verse, startMs: line2Start, stepMs: _step),
      ],
    );
  }
}