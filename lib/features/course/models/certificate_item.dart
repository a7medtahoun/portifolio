class CertificateItem {
  const CertificateItem({
    required this.id,
    required this.date,
    required this.name,
    this.imageBase64 = '',
    this.linkedinUrl = '',
  });

  final String id;
  final DateTime date;
  final String name;
  final String imageBase64;
  final String linkedinUrl;

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'name': name,
        'image': imageBase64,
        'linkedin': linkedinUrl,
      };

  factory CertificateItem.fromJson(Map<String, dynamic> j) => CertificateItem(
        id: j['id'] as String,
        date: DateTime.parse(j['date'] as String),
        name: (j['name'] as String?) ?? '',
        imageBase64: (j['image'] as String?) ?? '',
        linkedinUrl: (j['linkedin'] as String?) ?? '',
      );
}