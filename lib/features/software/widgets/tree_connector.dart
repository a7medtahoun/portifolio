import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// خيط نار بينزل من الجذر وينقسم على [count] فرع (RTL: الفرع الأول على اليمين)
class TreeConnector extends StatelessWidget {
  const TreeConnector({
    super.key,
    required this.progress,
    required this.height,
    required this.count,
  });

  final Animation<double> progress;
  final double height;
  final int count;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size(double.infinity, height),
        painter: _TreePainter(progress, count),
      ),
    );
  }
}

class _TreePainter extends CustomPainter {
  _TreePainter(this.progress, this.count) : super(repaint: progress);

  final Animation<double> progress;
  final int count;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final split = h * 0.4;
    final rect = Rect.fromLTWH(0, 0, w, h);

    final t = progress.value;
    final trunkT = (t / 0.35).clamp(0.0, 1.0);
    final branchT = ((t - 0.35) / 0.65).clamp(0.0, 1.0);

    _draw(canvas, Path()..moveTo(w / 2, 0)..lineTo(w / 2, split), trunkT, rect);

    for (var i = 0; i < count; i++) {
      // RTL: i = 0 على اليمين
      final x = w * (count - i - 0.5) / count;
      final path = Path()
        ..moveTo(w / 2, split)
        ..cubicTo(w / 2, h, x, split, x, h);
      _draw(canvas, path, branchT, rect);
    }
  }

  void _draw(Canvas canvas, Path path, double t, Rect rect) {
    if (t <= 0) return;
    final metric = path.computeMetrics().first;
    final part = metric.extractPath(0, metric.length * t);

    canvas.drawPath(
      part,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round
        ..color = AppColors.fire.withValues(alpha: 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.drawPath(
      part,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.fire, AppColors.tan],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant _TreePainter old) =>
      old.progress != progress || old.count != count;
}