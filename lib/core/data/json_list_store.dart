import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// مخزن عام: بيحفظ قايمة من أي نوع كـ JSON، لكل كورس مفتاح خاص
class JsonListStore<T> {
  const JsonListStore({
    required this.prefix,
    required this.fromJson,
    required this.toJson,
  });

  final String prefix;
  final T Function(Map<String, dynamic>) fromJson;
  final Map<String, dynamic> Function(T) toJson;

  String _key(String courseNumber) => '${prefix}_$courseNumber';

  Future<List<T>> load(String courseNumber) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_key(courseNumber));
      if (raw == null) return [];
      return [
        for (final e in jsonDecode(raw) as List) fromJson(e as Map<String, dynamic>),
      ];
    } catch (_) {
      return [];
    }
  }

  /// بترجع false لو الحفظ فشل (مثلاً مساحة المتصفح خلصت)
  Future<bool> save(String courseNumber, List<T> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(
        _key(courseNumber),
        jsonEncode([for (final i in items) toJson(i)]),
      );
    } catch (_) {
      return false;
    }
  }
}