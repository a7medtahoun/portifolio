import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // دوال مش const لأن .sp بتتحسب وقت التشغيل
  static TextStyle name() => GoogleFonts.arefRuqaa(
    color: Colors.white,
    fontSize: 36.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle poem() => GoogleFonts.arefRuqaa(
    color: Colors.white,
    fontSize: 26.sp,
    fontWeight: FontWeight.w400,
    height: 1.9,
    shadows: const [Shadow(color: AppColors.fire, blurRadius: 18)],
  );
  static TextStyle homeName() => GoogleFonts.arefRuqaa(
    color: Colors.white,
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    shadows: [
      Shadow(color: AppColors.fire.withValues(alpha: 0.6), blurRadius: 24),
    ],
  );

  static TextStyle role() =>
      GoogleFonts.arefRuqaa(color: Colors.white70, fontSize: 17.sp);

  static TextStyle cardTitle() => GoogleFonts.arefRuqaa(
    color: Colors.white,
    fontSize: 40.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle cardSubtitle() =>
      GoogleFonts.arefRuqaa(color: Colors.white60, fontSize: 16.sp);

  static TextStyle verse() =>
      GoogleFonts.arefRuqaa(color: Colors.white, fontSize: 20.sp, height: 2.0);

  static TextStyle cardAction() => GoogleFonts.arefRuqaa(
    color: Colors.white,
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle roleChip() => GoogleFonts.montserrat(
      color: Colors.white,
      fontSize: 10.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: 1.2,
    );

    static TextStyle pageTitle() => GoogleFonts.arefRuqaa(
      color: Colors.white,
      fontSize: 60.sp,
      fontWeight: FontWeight.w700,
      shadows: [Shadow(color: AppColors.fire.withValues(alpha: 0.6), blurRadius: 26)],
    );

static TextStyle pageVerse() => GoogleFonts.arefRuqaa(
      color: Colors.white,
      fontSize: 24.sp,
      height: 1.9,
      shadows: const [Shadow(color: AppColors.fire, blurRadius: 16)],
    );

static TextStyle branchTitle() => GoogleFonts.arefRuqaa(
      color: Colors.white,
      fontSize: 22.sp,
      fontWeight: FontWeight.w700,
    );

static TextStyle branchSub() => GoogleFonts.montserrat(
      color: AppColors.tan,
      fontSize: 10.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: 1.1,
    );

static TextStyle branchDesc() => GoogleFonts.arefRuqaa(
      color: Colors.white70,
      fontSize: 15.sp,
      height: 1.6,
    );

    static TextStyle courseName() => GoogleFonts.montserrat(
      color: Colors.white,
      fontWeight: FontWeight.w600,
      height: 1.15,
    );

static TextStyle courseNumber() => GoogleFonts.montserrat(
      color: AppColors.tan,
      fontWeight: FontWeight.w700,
    );

static TextStyle trackChip() => GoogleFonts.arefRuqaa(
      color: Colors.white,
      fontWeight: FontWeight.w700,
    );

static TextStyle rootTitle() => GoogleFonts.arefRuqaa(
      color: Colors.white,
      fontWeight: FontWeight.w700,
      shadows: [Shadow(color: AppColors.fire.withValues(alpha: 0.7), blurRadius: 14)],
    );
    static TextStyle entryTitle() => GoogleFonts.arefRuqaa(
      color: Colors.white,
      fontWeight: FontWeight.w700,
    );

static TextStyle entryLabel() => GoogleFonts.arefRuqaa(
      color: AppColors.tan,
      fontWeight: FontWeight.w700,
    );

static TextStyle entryBody() => GoogleFonts.arefRuqaa(
      color: Colors.white,
      height: 1.7,
    );
}
