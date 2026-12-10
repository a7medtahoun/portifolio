import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'star_badge.dart';

class DeenBackground extends StatefulWidget {
  const DeenBackground({super.key});

  @override
  State<DeenBackground> createState() => _DeenBackgroundState();
}

class _DeenBackgroundState extends State<DeenBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 7))
      ..repeat(reverse: true);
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
                AppColors.darkRed.withValues(alpha: 0.55),
              ],
            ),
          ),
        ),
        // إضاءة من فوق بتتنفس ببطء
        AnimatedBuilder(
          animation: _c,
          builder: (_, __) => DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -1.05),
                radius: 0.95,
                colors: [
                  AppColors.tan.withValues(alpha: 0.10 + 0.08 * _c.value),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        const RepaintBoundary(child: CustomPaint(painter: _PatternPainter())),
        // الزخرفة تتلاشى ناحية تحت
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.charcoal.withValues(alpha: 0.65),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PatternPainter extends CustomPainter {
  const _PatternPainter();

  Path _diamond(Offset c, double r) => Path()
    ..moveTo(c.dx, c.dy - r)
    ..lineTo(c.dx + r, c.dy)
    ..lineTo(c.dx, c.dy + r)
    ..lineTo(c.dx - r, c.dy)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    const t = 96.0;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppColors.tan.withValues(alpha: 0.085);

    final cols = (size.width / t).ceil() + 1;
    final rows = (size.height / t).ceil() + 1;

    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final center = Offset(c * t + t / 2, r * t + t / 2);
        canvas.drawPath(starPath(center, t * 0.42), paint);
        canvas.drawCircle(center, t * 0.12, paint);
        canvas.drawPath(_diamond(Offset(c * t, r * t), t * 0.14), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}