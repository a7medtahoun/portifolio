import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // نحمّل خط الرقعة قبل ما التطبيق يبدأ، عشان الشعر ميظهرش بخط مؤقت
  try {
    await GoogleFonts.pendingFonts([
      GoogleFonts.arefRuqaa(),
      GoogleFonts.arefRuqaa(fontWeight: FontWeight.w700),
    ]);
  } catch (_) {}
  runApp(const MyApp());
}