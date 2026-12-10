import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class _Ember {
  const _Ember(this.x, this.speed, this.size, this.phase, this.depth);
  final double x, speed, size, phase, depth;
}

class EmbersPainter extends CustomPainter {
  EmbersPainter({required this.t, required this.tilt, required this.fade});

  final double t;
  final Offset tilt;
  final double fade;

  static final List<_Ember> _embers = () {
    final r = math.Random(7);
    return List.generate(
      45,
      (_) => _Ember(
        r.nextDouble(),
        (1 + r.nextInt(3)).toDouble(), // أعداد صحيحة عشان اللوب يبقى سلس
        1.2 + r.nextDouble() * 2.8,
        r.nextDouble(),
        0.3 + r.nextDouble(),
      ),
    );
  }();

  @override
  void paint(Canvas canvas, Size size) {
    for (final e in _embers) {
      final p = (t * e.speed + e.phase) % 1.0;
      final y = size.height * (1 - p);
      final x = e.x * size.width +
          math.sin(p * 2 * math.pi + e.phase * 6) * 22 +
          tilt.dx * e.depth * 30;
      final alpha = (math.sin(p * math.pi) * 0.85 * fade).clamp(0.0, 1.0);
      final paint = Paint()
        ..color = AppColors.fire.withValues(alpha: alpha)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
      canvas.drawCircle(Offset(x, y), e.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant EmbersPainter old) => true;
}