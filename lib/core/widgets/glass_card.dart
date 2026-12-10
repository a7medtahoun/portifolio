import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app_strings.dart';
import '../theme/app_colors.dart';

class GlassCard extends StatelessWidget {
  const GlassCard({super.key, required this.child, required this.k});

  final Widget child;
  final double k;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16 * k),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22 * k),
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [AppColors.brown.withValues(alpha: 0.9), AppColors.charcoal],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        boxShadow: [
          BoxShadow(color: AppColors.fire.withValues(alpha: 0.15), blurRadius: 20),
        ],
      ),
      child: Directionality(textDirection: TextDirection.rtl, child: child),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.15, end: 0);
  }
}

/// زرارين التعديل والحذف
class CardActions extends StatelessWidget {
  const CardActions({
    super.key,
    required this.onEdit,
    required this.onDelete,
    required this.k,
  });

  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final double k;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: onEdit,
          tooltip: AppStrings.editEntry,
          icon: Icon(Icons.edit_rounded, color: AppColors.tan, size: 20 * k),
        ),
        IconButton(
          onPressed: onDelete,
          tooltip: AppStrings.delete,
          icon: Icon(Icons.delete_outline_rounded, color: AppColors.fire, size: 20 * k),
        ),
      ],
    );
  }
}