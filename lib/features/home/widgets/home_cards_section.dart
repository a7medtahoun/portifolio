import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio/core/utils/app_routes.dart';
import 'package:portfolio/features/deen/deen_screen.dart';
import 'package:portfolio/features/dunya/dunya_screen.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../models/home_card_data.dart';
import 'category_card.dart';

class HomeCardsSection extends StatelessWidget {
  const HomeCardsSection({super.key, this.circleSize = 230});

  final double circleSize;

  static const List<HomeCardData> _cards = [
    HomeCardData(
      title: AppStrings.dunyaTitle,
      subtitle: AppStrings.dunyaSubtitle,
      verseLine1: AppStrings.dunyaVerse1,
      verseLine2: AppStrings.dunyaVerse2,
      icon: Icons.hourglass_bottom_rounded,
      gradient: LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [AppColors.brown, AppColors.charcoal],
      ),
      glow: AppColors.tan,
    ),
    HomeCardData(
      title: AppStrings.deenTitle,
      subtitle: AppStrings.deenSubtitle,
      verseLine1: AppStrings.deenVerse1,
      verseLine2: AppStrings.deenVerse2,
      icon: Icons.mosque_rounded,
      gradient: LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [AppColors.red, AppColors.darkRed],
      ),
      glow: AppColors.fire,
    ),
  ];

void _open(BuildContext context, int i) {
  final Widget page = i == 0 ? const DunyaScreen() : const DeenScreen();
  Navigator.of(context).push(AppRoutes.fade(page));
}

  Widget _circle(BuildContext context, int i) {
    return CategoryCard(
      data: _cards[i],
      size: circleSize,
      onTap: () => _open(context, i),
    )
        .animate(delay: (1200 + i * 250).ms)
        .fadeIn(duration: 700.ms)
        .scale(
          begin: const Offset(0.7, 0.7),
          end: const Offset(1, 1),
          duration: 700.ms,
          curve: Curves.easeOutBack,
        );
  }

  @override
  Widget build(BuildContext context) {
    // rtl: الدنيا على اليمين والدين على الشمال
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _circle(context, 0),
          SizedBox(width: circleSize * 0.18),
          _circle(context, 1),
        ],
      ),
    );
  }
}