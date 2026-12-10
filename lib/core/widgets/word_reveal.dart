import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// بيظهر النص كلمة كلمة بـ blur و fade (بنقسم على الكلمات عشان الحروف العربي تفضل متصلة)
class WordReveal extends StatelessWidget {
  const WordReveal({
    super.key,
    required this.text,
    required this.style,
    this.startMs = 0,
    this.stepMs = 200,
  });

  final String text;
  final TextStyle style;
  final int startMs;
  final int stepMs;

  int get wordCount => text.split(' ').length;

  @override
  Widget build(BuildContext context) {
    final words = text.split(' ');
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        runSpacing: 2,
        children: [
          for (var i = 0; i < words.length; i++)
            Text(words[i], style: style)
                .animate(delay: (startMs + i * stepMs).ms)
                .fadeIn(duration: 700.ms)
                .blur(begin: const Offset(8, 8), end: Offset.zero, duration: 700.ms)
                .slideY(begin: 0.5, end: 0, duration: 700.ms, curve: Curves.easeOutCubic),
        ],
      ),
    );
  }
}