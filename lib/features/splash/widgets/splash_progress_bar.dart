import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../splash_config.dart';

class SplashProgressBar extends StatelessWidget {
  const SplashProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: SplashConfig.duration,
        builder: (_, v, __) => FractionallySizedBox(
          widthFactor: v,
          child: Container(
            height: 3,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [AppColors.darkRed, AppColors.fire]),
            ),
          ),
        ),
      ),
    );
  }
}