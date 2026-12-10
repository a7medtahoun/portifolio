import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class HubCard extends StatefulWidget {
  const HubCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    required this.k,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final double k;

  @override
  State<HubCard> createState() => _HubCardState();
}

class _HubCardState extends State<HubCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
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
            padding: EdgeInsets.symmetric(horizontal: 12 * k, vertical: 22 * k),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26 * k),
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [AppColors.brown.withValues(alpha: 0.9), AppColors.charcoal],
              ),
              border: Border.all(
                color: _hovered ? AppColors.fire : Colors.white.withValues(alpha: 0.14),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.fire.withValues(alpha: _hovered ? 0.5 : 0.18),
                  blurRadius: _hovered ? 38 : 22,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(12 * k),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.3),
                    border: Border.all(color: AppColors.fire.withValues(alpha: 0.6)),
                  ),
                  child: Icon(widget.icon, color: Colors.white, size: 30 * k),
                ),
                SizedBox(height: 12 * k),
                Text(widget.title,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.branchTitle().copyWith(fontSize: 24 * k)),
                SizedBox(height: 4 * k),
                Text(widget.subtitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.branchSub().copyWith(fontSize: 10 * k)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}