import 'package:flutter/material.dart';
import 'package:portfolio/core/widgets/embers_painter.dart';
import '../theme/app_colors.dart';


class AppBackground extends StatefulWidget {
  const AppBackground({super.key});

  @override
  State<AppBackground> createState() => _AppBackgroundState();
}

class _AppBackgroundState extends State<AppBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 14))
      ..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.charcoal,
                AppColors.charcoal,
                AppColors.darkRed.withValues(alpha: 0.7),
              ],
            ),
          ),
        ),
        // توهج خفيف ورا الأفاتار
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.7),
              radius: 0.9,
              colors: [
                AppColors.fire.withValues(alpha: 0.22),
                Colors.transparent,
              ],
            ),
          ),
        ),
        // RepaintBoundary عشان رسم الجمرات ميأثرش على باقي الشاشة
        RepaintBoundary(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _c,
              builder: (_, __) => CustomPaint(
                painter: EmbersPainter(t: _c.value, tilt: Offset.zero, fade: 0.8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}