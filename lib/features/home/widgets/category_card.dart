import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/home_card_data.dart';

class CategoryCard extends StatefulWidget {
  const CategoryCard({
    super.key,
    required this.data,
    required this.onTap,
    this.size = 230,
  });

  final HomeCardData data;
  final VoidCallback onTap;
  final double size;

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  Offset _tilt = Offset.zero;
  bool _hovered = false;

  void _onHover(PointerHoverEvent e) {
    final s = widget.size;
    setState(() {
      _tilt = Offset(
        (e.localPosition.dx / s - 0.5) * 2,
        (e.localPosition.dy / s - 0.5) * 2,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    final s = widget.size;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _tilt = Offset.zero;
      }),
      onHover: _onHover,
      child: GestureDetector(
        onTap: widget.onTap,
        child: TweenAnimationBuilder<Offset>(
          tween: Tween(begin: Offset.zero, end: _tilt),
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          builder: (_, tilt, child) => Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateX(-tilt.dy * 0.18)
              ..rotateY(tilt.dx * 0.18)
              ..scale(_hovered ? 1.06 : 1.0),
            child: child,
          ),
          child: SizedBox.square(
            dimension: s,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // الدايرة نفسها
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: d.gradient,
                    border: Border.all(
                      color: _hovered
                          ? AppColors.fire
                          : Colors.white.withValues(alpha: 0.15),
                      width: _hovered ? 2.5 : 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: d.glow.withValues(alpha: _hovered ? 0.6 : 0.28),
                        blurRadius: _hovered ? 46 : 26,
                        spreadRadius: _hovered ? 3 : 0,
                      ),
                    ],
                  ),
                ),
                // حلقة داخلية رفيعة
                Padding(
                  padding: EdgeInsets.all(s * 0.06),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: d.glow.withValues(alpha: _hovered ? 0.8 : 0.3),
                      ),
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                // المحتوى
                Padding(
                  padding: EdgeInsets.all(s * 0.14),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      child: _hovered
                          ? _VerseFace(data: d, size: s, key: const ValueKey('v'))
                          : _TitleFace(data: d, size: s, key: const ValueKey('t')),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TitleFace extends StatelessWidget {
  const _TitleFace({super.key, required this.data, required this.size});
  final HomeCardData data;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(data.icon, color: Colors.white, size: size * 0.2),
            SizedBox(height: size * 0.03),
            Text(data.title,
                style: AppTextStyles.cardTitle().copyWith(fontSize: size * 0.2)),
            Text(data.subtitle,
                style:
                    AppTextStyles.cardSubtitle().copyWith(fontSize: size * 0.07)),
          ],
        ),
      ),
    );
  }
}

class _VerseFace extends StatelessWidget {
  const _VerseFace({super.key, required this.data, required this.size});
  final HomeCardData data;
  final double size;

  @override
  Widget build(BuildContext context) {
    final verse = AppTextStyles.verse().copyWith(fontSize: size * 0.075, height: 1.9);
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(data.verseLine1, textAlign: TextAlign.center, style: verse),
            Text(data.verseLine2, textAlign: TextAlign.center, style: verse),
            SizedBox(height: size * 0.04),
            Text(AppStrings.cardAction,
                style: AppTextStyles.cardAction()
                    .copyWith(fontSize: size * 0.07, color: AppColors.tan)),
          ],
        ),
      ),
    );
  }
}