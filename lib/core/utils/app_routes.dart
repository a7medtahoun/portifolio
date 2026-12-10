import 'package:flutter/material.dart';

class AppRoutes {
  AppRoutes._();

  /// انتقال بـ fade ناعم بين الصفحات
  static Route<T> fade<T>(Widget page) => PageRouteBuilder<T>(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      );
}