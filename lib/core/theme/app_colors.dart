import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // يمنع إنشاء object من الكلاس، هو مجرد حاوية للثوابت

  static const Color red = Color(0xFFA91F2B);
  static const Color fire = Color(0xFFF2412F);
  static const Color darkRed = Color(0xFF6E1118);
  static const Color charcoal = Color(0xFF1E2423);
  static const Color brown = Color(0xFF3B1F14);
  static const Color tan = Color(0xFFA8714A);
  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [fire, red, darkRed],
  );
}