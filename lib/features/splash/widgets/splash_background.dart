import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/screen_helper.dart';
import '../../../core/widgets/embers_painter.dart';

// نسبة عرض الصورة لطولها (736 / 1318). غيّرها لو صورتك مقاس تاني
const double kPortraitRatio = 736 / 1318;

class SplashBackground extends StatelessWidget {
  const SplashBackground({
    super.key,
    required this.intro,
    required this.t,
    required this.tilt,
  });

  final double intro;
  final double t;
  final Offset tilt;

  @override
  Widget build(BuildContext context) {
    final a = t * 2 * math.pi;
    final scale = 1.28 - 0.14 * intro;
    final pulse = 0.30 + 0.12 * math.sin(a * 2);
    final isWide = ScreenHelper.isWide(context);

    final matrix = Matrix4.identity()
      ..setEntry(3, 2, 0.0008) // ده اللي بيفعّل المنظور 3D
      ..rotateY(tilt.dx * 0.06)
      ..rotateX(-tilt.dy * 0.04)
      ..scale(scale);

    return Stack(
      fit: StackFit.expand,
      children: [
        // خلفية بنفس لون الصورة، تظهر على جنب الصورة في الشاشات العريضة
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.3),
              radius: 1.1,
              colors: [AppColors.red, AppColors.darkRed, Colors.black],
            ),
          ),
        ),
        Opacity(
          opacity: intro,
          child: Transform(
            alignment: Alignment.center,
            transform: matrix,
            child: _Portrait(isWide: isWide),
          ),
        ),
        // توهج الشمس بيتحرك عكس الصورة (إحساس عمق)
        IgnorePointer(
          child: Transform.translate(
            offset: Offset(-tilt.dx * 22, -tilt.dy * 16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.05, -0.38),
                  radius: 0.75,
                  colors: [
                    AppColors.fire.withValues(alpha: pulse * intro),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        IgnorePointer(
          child: CustomPaint(
            painter: EmbersPainter(t: t, tilt: tilt, fade: intro),
          ),
        ),
      ],
    );
  }
}

class _Portrait extends StatelessWidget {
  const _Portrait({required this.isWide});
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      'assets/images/visual.png',
      fit: isWide ? BoxFit.fitHeight : BoxFit.cover,
      alignment: const Alignment(0, -0.15),
    );
    if (!isWide) return image;

    // على الشاشة العريضة: نعرض الصورة كاملة بالطول ونذوّب حوافها الجانبية
    return LayoutBuilder(builder: (context, box) {
      final f = (box.maxHeight * kPortraitRatio / box.maxWidth).clamp(0.0, 1.0);
      final l = 0.5 - f / 2;
      final r = 0.5 + f / 2;
      final fade = f * 0.22;
      return ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (rect) => LinearGradient(
          colors: const [Colors.transparent, Colors.black, Colors.black, Colors.transparent],
          stops: [l, l + fade, r - fade, r],
        ).createShader(rect),
        child: image,
      );
    });
  }
}