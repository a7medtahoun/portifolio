class ProjectItem {
  const ProjectItem({
    required this.id,
    required this.date,
    required this.name,
    this.imageBase64 = '',
    this.repoUrl = '',
    this.liveUrl = '',
  });

  final String id;
  final DateTime date;
  final String name;
  final String imageBase64;
  final String repoUrl;
  final String liveUrl;

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'name': name,
        'image': imageBase64,
        'repo': repoUrl,
        'live': liveUrl,
      };

  factory ProjectItem.fromJson(Map<String, dynamic> j) => ProjectItem(
        id: j['id'] as String,
        date: DateTime.parse(j['date'] as String),
        name: (j['name'] as String?) ?? '',
        imageBase64: (j['image'] as String?) ?? '',
        repoUrl: (j['repo'] as String?) ?? '',
        liveUrl: (j['live'] as String?) ?? '',
      );
}