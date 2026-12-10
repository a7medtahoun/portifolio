import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_text_styles.dart';
import '../splash_config.dart';

class PoemLine extends StatelessWidget {
  const PoemLine({super.key, required this.words, required this.startMs});

  final List<String> words;
  final int startMs;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 2,
      children: [
        // بنقسم على الكلمات مش الحروف، عشان الحروف العربي لازم تفضل متصلة
        for (var i = 0; i < words.length; i++)
          Text(words[i], style: AppTextStyles.poem())
              .animate(delay: (startMs + i * SplashConfig.wordStepMs).ms)
              .fadeIn(duration: 700.ms)
              .blur(begin: const Offset(8, 8), end: Offset.zero, duration: 700.ms)
              .slideY(begin: 0.5, end: 0, duration: 700.ms, curve: Curves.easeOutCubic),
      ],
    );
  }
}