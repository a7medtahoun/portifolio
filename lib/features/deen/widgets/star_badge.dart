import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// نجمة ثمانية الرؤوس (16 نقطة بنصفي قطر متبادلين)
Path starPath(Offset c, double outer, {double inner = 0.78}) {
  final p = Path();
  for (var i = 0; i < 16; i++) {
    final a = -math.pi / 2 + i * math.pi / 8;
    final r = i.isEven ? outer : outer * inner;
    final x = c.dx + math.cos(a) * r;
    final y = c.dy + math.sin(a) * r;
    if (i == 0) {
      p.moveTo(x, y);
    } else {
      p.lineTo(x, y);
    }
  }
  p.close();
  return p;
}

class StarBadge extends StatelessWidget {
  const StarBadge({super.key, required this.size, required this.child});

  final double size;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: const _StarBadgePainter(),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(size * 0.22),
            child: FittedBox(fit: BoxFit.scaleDown, child: child),
          ),
        ),
      ),
    );
  }
}

class _StarBadgePainter extends CustomPainter {
  const _StarBadgePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final path = starPath(c, size.width / 2 - 2, inner: 0.8);
    final rect = Offset.zero & size;

    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.fire.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawPath(
      path,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.fire, AppColors.darkRed],
        ).createShader(rect),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = AppColors.tan,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}