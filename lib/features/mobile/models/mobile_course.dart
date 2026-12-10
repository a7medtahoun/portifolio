class MobileCourse {
  const MobileCourse({
    required this.title,
    required this.platform,
    this.instructor = '',
    this.tags = const [],
  });

  final String title;
  final String platform;
  final String instructor;
  final List<String> tags;
}