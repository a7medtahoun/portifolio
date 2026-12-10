import 'package:flutter/material.dart';

class ScreenHelper {
  ScreenHelper._();

  /// الشاشة العريضة (لابتوب/تابلت)، نسبة العرض للطول أكبر من 0.7
  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).aspectRatio > 0.7;
      /// حجم الدايرة حسب الشاشة (من الأصغر بين العرض والارتفاع)
static double circleSize(BuildContext context) {
  final s = MediaQuery.sizeOf(context);
  final byWidth = s.width * 0.40;   // دايرتين جنب بعض ياخدوا ~80% من العرض
  final byHeight = s.height * 0.34; // وميعدوش ثلث الارتفاع تقريباً
  return (byWidth < byHeight ? byWidth : byHeight).clamp(130.0, 280.0);
}

static double avatarSize(BuildContext context) {
  final h = MediaQuery.sizeOf(context).height;
  return (h * 0.15).clamp(80.0, 140.0);
}
/// معامل التكبير/التصغير لصفحات المحتوى، من العرض والارتفاع المتاحين
static double pageScale(double width, double height) {
  final byHeight = height / 640;
  final byWidth = width / 420;
  return (byHeight < byWidth ? byHeight : byWidth).clamp(0.6, 1.3);
}
/// معامل الشجرة: التصميم الأصلي 1100 × 800
static double treeScale(double width, double height) {
  final byWidth = (width - 32) / 1100;
  final byHeight = (height - 24) / 800;
  return (byWidth < byHeight ? byWidth : byHeight).clamp(0.5, 1.4);
}
}