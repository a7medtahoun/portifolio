import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../splash_config.dart';
import 'poem_line.dart';

class SplashTextBlock extends StatelessWidget {
  const SplashTextBlock({super.key});

  @override
  Widget build(BuildContext context) {
    final line2Start = SplashConfig.poemStartMs +
        AppStrings.poemLine1.length * SplashConfig.wordStepMs +
        SplashConfig.lineGapMs;

    return LayoutBuilder(
      builder: (context, box) {
        // العرض المتاح: أقصى حاجة 760 وعلى الموبايل بيتقلص مع الشاشة
        final contentWidth = math.min(760.0, box.maxWidth - 48);

        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(bottom: 56.h, top: 16),
            // لو النص أطول من الارتفاع المتاح بيصغر تلقائي ومفيش Overflow
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SizedBox(
                width: contentWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(AppStrings.name,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.name())
                        .animate(delay: SplashConfig.nameDelayMs.ms)
                        .fadeIn(duration: 900.ms)
                        .blur(
                            begin: const Offset(12, 12),
                            end: Offset.zero,
                            duration: 900.ms)
                        .slideY(
                            begin: 0.4,
                            end: 0,
                            duration: 900.ms,
                            curve: Curves.easeOutCubic),
                    SizedBox(height: 12.h),
                    Container(
                      height: 2,
                      width: 120,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [AppColors.fire, AppColors.darkRed]),
                      ),
                    )
                        .animate(delay: SplashConfig.dividerDelayMs.ms)
                        .scaleX(
                            begin: 0,
                            end: 1,
                            duration: 800.ms,
                            curve: Curves.easeOutCubic),
                    SizedBox(height: 18.h),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Column(
                        children: [
                          PoemLine(
                              words: AppStrings.poemLine1,
                              startMs: SplashConfig.poemStartMs),
                          SizedBox(height: 6.h),
                          PoemLine(
                              words: AppStrings.poemLine2,
                              startMs: line2Start),
                        ],
                      ),
                    )
                        .animate(delay: SplashConfig.shimmerDelayMs.ms)
                        .shimmer(duration: 1400.ms, color: Colors.white70),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}