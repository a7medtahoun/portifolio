import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'avatar_badge.dart';

class HomeHeader extends StatelessWidget {
const HomeHeader({super.key, this.avatarSize = 96});
final double avatarSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AvatarBadge(size: 96)
            .animate()
            .fadeIn(duration: 800.ms)
            .scale(
              begin: const Offset(0.6, 0.6),
              end: const Offset(1, 1),
              duration: 900.ms,
              curve: Curves.easeOutBack,
            ),
        SizedBox(height: 14.h),
        Text(AppStrings.homeName,
                textAlign: TextAlign.center, style: AppTextStyles.homeName())
            .animate(delay: 400.ms)
            .fadeIn(duration: 800.ms)
            .blur(begin: const Offset(10, 10), end: Offset.zero, duration: 800.ms)
            .slideY(begin: 0.3, end: 0, duration: 800.ms, curve: Curves.easeOutCubic)
            .shimmer(delay: 1400.ms, duration: 1800.ms, color: Colors.white54),
        SizedBox(height: 10.h),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 8,
          children: const [
            _RoleChip(AppStrings.roleSoftware),
            _RoleChip(AppStrings.roleFlutter),
          ],
        ).animate(delay: 800.ms).fadeIn(duration: 600.ms).slideY(begin: 0.5, end: 0),
      ],
    );
  }
}

class _RoleChip extends StatelessWidget {
  const _RoleChip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: AppColors.fire.withValues(alpha: 0.7)),
        color: AppColors.fire.withValues(alpha: 0.12),
      ),
      child: Text(label, style: AppTextStyles.roleChip()),
    );
  }
}