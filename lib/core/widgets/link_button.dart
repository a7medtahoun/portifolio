import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/link_helper.dart';

class LinkButton extends StatelessWidget {
  const LinkButton({
    super.key,
    required this.icon,
    required this.label,
    required this.url,
    required this.k,
  });

  final IconData icon;
  final String label;
  final String url;
  final double k;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => LinkHelper.open(url),
      icon: Icon(icon, size: 18 * k),
      label: Text(label, style: AppTextStyles.entryTitle().copyWith(fontSize: 14 * k)),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
        side: BorderSide(color: AppColors.fire.withValues(alpha: 0.7)),
        backgroundColor: AppColors.fire.withValues(alpha: 0.1),
      ),
    );
  }
}