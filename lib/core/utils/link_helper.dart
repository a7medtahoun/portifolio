import 'package:url_launcher/url_launcher.dart';

class LinkHelper {
  LinkHelper._();

  /// بيضيف https:// لو الرابط مكتوب من غيرها
  static String normalize(String raw) {
    final t = raw.trim();
    if (t.isEmpty) return '';
    if (t.startsWith('http://') || t.startsWith('https://')) return t;
    return 'https://$t';
  }

  static Future<void> open(String raw) async {
    final uri = Uri.tryParse(normalize(raw));
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
