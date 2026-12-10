import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// خيط نار بينزل من فوق وينقسم لفرعين
class BranchConnector extends StatelessWidget {
  const BranchConnector({super.key, required this.progress, required this.height});

  final Animation<double> progress;
  final double height;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size(double.infinity, height),
        painter: _ConnectorPainter(progress),
      ),
    );
  }
}

class _ConnectorPainter extends CustomPainter {
  _ConnectorPainter(this.progress) : super(repaint: progress);

  final Animation<double> progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final split = h * 0.42;
    final rect = Rect.fromLTWH(0, 0, w, h);

    final trunk = Path()
      ..moveTo(w / 2, 0)
      ..lineTo(w / 2, split);
    // الفرعين بينزلوا رأسي، يميلوا، وبعدين يكملوا رأسي (منحنى S)
    final left = Path()
      ..moveTo(w / 2, split)
      ..cubicTo(w / 2, h, w / 4, split, w / 4, h);
    final right = Path()
      ..moveTo(w / 2, split)
      ..cubicTo(w / 2, h, w * 3 / 4, split, w * 3 / 4, h);

    final t = progress.value;
    final trunkT = (t / 0.4).clamp(0.0, 1.0);
    final branchT = ((t - 0.4) / 0.6).clamp(0.0, 1.0);

    _draw(canvas, trunk, trunkT, rect);
    _draw(canvas, left, branchT, rect);
    _draw(canvas, right, branchT, rect);
  }

  void _draw(Canvas canvas, Path path, double t, Rect rect) {
    if (t <= 0) return;
    final metric = path.computeMetrics().first;
    final part = metric.extractPath(0, metric.length * t);

    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..color = AppColors.fire.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.fire, AppColors.tan],
      ).createShader(rect);

    canvas.drawPath(part, glow);
    canvas.drawPath(part, line);

    // نقطة مضيئة في رأس الخيط وهو بينزل
    if (t < 1) {
      final tangent = metric.getTangentForOffset(metric.length * t);
      if (tangent != null) {
        canvas.drawCircle(
          tangent.position,
          4,
          Paint()
            ..color = Colors.white
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _ConnectorPainter old) => old.progress != progress;
}