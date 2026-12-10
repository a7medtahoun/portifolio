import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/screen_helper.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/back_pill.dart';
import 'widgets/software_tree.dart';

class SoftwareScreen extends StatelessWidget {
  const SoftwareScreen({super.key});

  static const double _wideBreakpoint = 760;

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
                final wide = box.maxWidth >= _wideBreakpoint;
                final k = wide
                    ? ScreenHelper.treeScale(box.maxWidth, box.maxHeight)
                    : 1.0;

                return SingleChildScrollView(
                  // سكرول احتياطي: بيظهر بس لو الشاشة قصيرة جداً أو موبايل
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: box.maxHeight),
                    child: Center( 
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16, vertical: wide ? 12 : 56),
                        child: SoftwareTree(k: k, compact: !wide),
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