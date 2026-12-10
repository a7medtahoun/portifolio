class StudyEntry {
  const StudyEntry({
    required this.id,
    required this.date,
    required this.videos,
    this.learned = '',
    this.missing = '',
    this.notes = '',
  });

  final String id;
  final DateTime date;
  final int videos;
  final String learned;
  final String missing;
  final String notes;

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'videos': videos,
        'learned': learned,
        'missing': missing,
        'notes': notes,
      };

  factory StudyEntry.fromJson(Map<String, dynamic> j) => StudyEntry(
        id: j['id'] as String,
        date: DateTime.parse(j['date'] as String),
        videos: j['videos'] as int,
        learned: (j['learned'] as String?) ?? '',
        missing: (j['missing'] as String?) ?? '',
        notes: (j['notes'] as String?) ?? '',
      );
}