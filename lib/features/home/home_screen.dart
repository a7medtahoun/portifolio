import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/screen_helper.dart';
import '../../core/widgets/app_background.dart';
import 'widgets/home_cards_section.dart';
import 'widgets/home_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final circle = ScreenHelper.circleSize(context);
    final avatar = ScreenHelper.avatarSize(context);

    return Scaffold(
      backgroundColor: AppColors.charcoal,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AppBackground(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                // سكرول احتياطي بس للشاشات القصيرة جداً، غير كده مش بيظهر
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: box.maxHeight),
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12.h),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          HomeHeader(avatarSize: avatar),
                          SizedBox(height: 24.h),
                          HomeCardsSection(circleSize: circle),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}