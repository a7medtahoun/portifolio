import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class OrnamentDivider extends StatelessWidget {
  const OrnamentDivider({super.key, this.width = 120});

  final double width;

  Widget _line(bool fadeLeft) => Expanded(
        child: Container(
          height: 1,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: fadeLeft
                  ? [Colors.transparent, AppColors.tan]
                  : [AppColors.tan, Colors.transparent],
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Row(
        children: [
          _line(true),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7),
            child: Transform.rotate(
              angle: math.pi / 4,
              child: Container(width: 7, height: 7, color: AppColors.tan),
            ),
          ),
          _line(false),
        ],
      ),
    );
  }
}