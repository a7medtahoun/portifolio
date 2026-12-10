import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class CourseTabs extends StatelessWidget {
  const CourseTabs({
    super.key,
    required this.index,
    required this.counts,
    required this.onChanged,
    required this.k,
  });

  final int index;
  final List<int> counts;
  final ValueChanged<int> onChanged;
  final double k;

  static const _labels = [AppStrings.tabStudy, AppStrings.tabCert, AppStrings.tabProjects];
  static const _icons = [
    Icons.menu_book_rounded,
    Icons.workspace_premium_rounded,
    Icons.rocket_launch_rounded,
  ];

  Widget _tab(int i) {
    final active = i == index;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => onChanged(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: EdgeInsets.symmetric(horizontal: 16 * k, vertical: 9 * k),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            gradient: active
                ? const LinearGradient(colors: [AppColors.fire, AppColors.darkRed])
                : null,
            color: active ? null : Colors.black.withValues(alpha: 0.28),
            border: Border.all(
              color: active ? AppColors.fire : Colors.white.withValues(alpha: 0.2),
            ),
            boxShadow: active
                ? [BoxShadow(color: AppColors.fire.withValues(alpha: 0.4), blurRadius: 18)]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_icons[i], size: 18 * k, color: active ? Colors.white : AppColors.tan),
              SizedBox(width: 6 * k),
              Text(_labels[i],
                  style: AppTextStyles.entryTitle().copyWith(fontSize: 15 * k)),
              if (counts[i] > 0) ...[
                SizedBox(width: 6 * k),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 7 * k, vertical: 1 * k),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.black.withValues(alpha: 0.35),
                  ),
                  child: Text('${counts[i]}',
                      style: AppTextStyles.courseNumber().copyWith(fontSize: 12 * k)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 10 * k,
        runSpacing: 8 * k,
        children: [for (var i = 0; i < 3; i++) _tab(i)],
      ),
    );
  }
}