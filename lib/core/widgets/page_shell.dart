import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/screen_helper.dart';
import 'app_background.dart';
import 'back_pill.dart';

class PageShell extends StatelessWidget {
  const PageShell({
    super.key,
    required this.builder,
    this.floatingActionButton,
    this.background = const AppBackground(),
  });

  final Widget Function(BuildContext context, double k, double contentW) builder;
  final Widget? floatingActionButton;
  final Widget background;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.charcoal,
      floatingActionButton: floatingActionButton,
      body: Stack(
        fit: StackFit.expand,
        children: [
          background,
          SafeArea(
            child: LayoutBuilder(
              builder: (context, box) {
                final k = ScreenHelper.pageScale(box.maxWidth, box.maxHeight)
                    .clamp(0.8, 1.2);
                final contentW = math.min(box.maxWidth - 32, 900.0);

                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: box.maxHeight),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 64, 16, 100),
                        child: SizedBox(
                          width: contentW,
                          child: builder(context, k, contentW),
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