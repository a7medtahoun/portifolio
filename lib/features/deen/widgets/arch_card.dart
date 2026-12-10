import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'ornament_divider.dart';

class ArchCard extends StatefulWidget {
  const ArchCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    required this.width,
    required this.k,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final double width;
  final double k;

  @override
  State<ArchCard> createState() => _ArchCardState();
}

class _ArchCardState extends State<ArchCard> {
  bool _hovered = false;

  // قوس من فوق (نص قطره = نص العرض) وزوايا ناعمة من تحت
  BorderRadius _arch(double w, double bottom) => BorderRadius.only(
        topLeft: Radius.circular(w / 2),
        topRight: Radius.circular(w / 2),
        bottomLeft: Radius.circular(bottom),
        bottomRight: Radius.circular(bottom),
      );

  @override
  Widget build(BuildContext context) {
    final w = widget.width;
    final k = widget.k;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _hovered ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: w,
            height: w * 1.42,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: _arch(w, 26 * k),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.darkRed.withValues(alpha: _hovered ? 0.95 : 0.7),
                  AppColors.charcoal,
                ],
              ),
              border: Border.all(
                color: _hovered ? AppColors.tan : AppColors.tan.withValues(alpha: 0.5),
                width: 1.6,
              ),
              boxShadow: [
                BoxShadow(
                  color: (_hovered ? AppColors.tan : AppColors.fire)
                      .withValues(alpha: _hovered ? 0.4 : 0.18),
                  blurRadius: _hovered ? 36 : 22,
                ),
              ],
            ),
            // الإطار الداخلي (الإطار المزدوج)
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: _arch(w - 12, 20 * k),
                border: Border.all(color: AppColors.tan.withValues(alpha: 0.22)),
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(10, w * 0.16, 10, 12 * k),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(11 * k),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.3),
                        border: Border.all(color: AppColors.tan.withValues(alpha: 0.7)),
                      ),
                      child: Icon(widget.icon, color: Colors.white, size: 28 * k),
                    ),
                    SizedBox(height: 10 * k),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(widget.title,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.branchTitle().copyWith(fontSize: 22 * k)),
                    ),
                    SizedBox(height: 6 * k),
                    OrnamentDivider(width: w * 0.4),
                    SizedBox(height: 6 * k),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(widget.subtitle,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.cardSubtitle().copyWith(fontSize: 13 * k)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}