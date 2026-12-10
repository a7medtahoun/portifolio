import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/study_entry.dart';

/// المكان الوحيد اللي بيعرف إزاي البيانات بتتخزن. لو غيرنا التخزين نعدّل هنا بس
class StudyRepository {
  String _key(String courseNumber) => 'study_$courseNumber';

  Future<List<StudyEntry>> load(String courseNumber) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key(courseNumber));
      if (raw == null) return [];
      final list = jsonDecode(raw) as List;
      return [
        for (final e in list) StudyEntry.fromJson(e as Map<String, dynamic>),
      ];
    } catch (_) {
      return [];
    }
  }

  Future<void> save(String courseNumber, List<StudyEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key(courseNumber),
      jsonEncode([for (final e in entries) e.toJson()]),
    );
  }
}