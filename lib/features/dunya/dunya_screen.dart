import 'package:flutter/material.dart';
import 'package:portfolio/core/utils/app_routes.dart';
import 'package:portfolio/features/mobile/mobile_screen.dart';
import 'package:portfolio/features/software/software_screen.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/screen_helper.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/back_pill.dart';
import 'models/branch_data.dart';
import 'widgets/dunya_branches.dart';
import 'widgets/dunya_header.dart';

class DunyaScreen extends StatelessWidget {
  const DunyaScreen({super.key});

  void _onSelect(BuildContext context, BranchData b) {
    // لسه مفيش صفحات للفروع، هنربطها بعدين
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.darkRed,
          behavior: SnackBarBehavior.floating,
          content: Text(
            '${b.title}: ${AppStrings.comingSoon}',
            textAlign: TextAlign.center,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.charcoal,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AppBackground(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, box) {
                final k = ScreenHelper.pageScale(box.maxWidth, box.maxHeight);

                return SingleChildScrollView(
                  // سكرول احتياطي للشاشات القصيرة جداً بس
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: box.maxHeight),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 800),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 48,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              DunyaHeader(k: k),
                              SizedBox(height: 12 * k),
                              DunyaBranches(
                                k: k,
                                onSelect: (b) {
                                  if (b.title == AppStrings.softwareTitle) {
                                    Navigator.of(context).push(
                                      AppRoutes.fade(const SoftwareScreen()),
                                    );
                                  } else if (b.title ==
                                      AppStrings.mobileTitle) {
                                    Navigator.of(context).push(
                                      AppRoutes.fade(const MobileScreen()),
                                    );
                                  } else {
                                    _onSelect(context, b);
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(padding: EdgeInsets.all(14), child: BackPill()),
            ),
          ),
        ],
      ),
    );
  }
}
