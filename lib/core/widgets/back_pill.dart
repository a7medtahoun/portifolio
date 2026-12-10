import 'package:flutter/material.dart';
import '../constants/app_strings.dart';

class BackPill extends StatelessWidget {
  const BackPill({super.key});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.back,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => Navigator.of(context).maybePop(),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: 0.3),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            // السهم لليمين لأن الصفحة RTL والرجوع بيبقى ناحية اليمين
            child: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 22),
          ),
        ),
      ),
    );
  }
}