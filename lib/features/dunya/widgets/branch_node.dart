import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/branch_data.dart';

class BranchNode extends StatefulWidget {
  const BranchNode({
    super.key,
    required this.data,
    required this.onTap,
    required this.k,
  });

  final BranchData data;
  final VoidCallback onTap;
  final double k;

  @override
  State<BranchNode> createState() => _BranchNodeState();
}

class _BranchNodeState extends State<BranchNode> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    final k = widget.k;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _hovered ? 1.04 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.symmetric(horizontal: 12 * k, vertical: 16 * k),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24 * k),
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
                  color: AppColors.fire.withValues(alpha: _hovered ? 0.45 : 0.18),
                  blurRadius: _hovered ? 40 : 22,
                ),
              ],
            ),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(9 * k),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.3),
                      border: Border.all(color: AppColors.fire.withValues(alpha: 0.6)),
                    ),
                    child: Icon(d.icon, color: Colors.white, size: 26 * k),
                  ),
                  SizedBox(height: 10 * k),
                  Text(d.title,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.branchTitle().copyWith(fontSize: 22 * k)),
                  SizedBox(height: 4 * k),
                  Text(d.subtitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.branchSub().copyWith(fontSize: 10 * k)),
                  SizedBox(height: 8 * k),
                  Text(d.description,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.branchDesc().copyWith(fontSize: 15 * k)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}