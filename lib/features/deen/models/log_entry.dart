class LogEntry {
  const LogEntry({
    required this.id,
    required this.date,
    required this.amount,
    this.kind = 0,
    this.note = '',
  });

  final String id;
  final DateTime date;
  final int amount; // عدد المرات، أو عدد الأوراد، أو رقم المحاضرة
  final int kind; // ترتيب النوع في config.kinds (مثلاً 0 = حفظ جديد)
  final String note;

  Map<String, dynamic> toJson() => {
        'id': id,
        'date': date.toIso8601String(),
        'amount': amount,
        'kind': kind,
        'note': note,
      };

  factory LogEntry.fromJson(Map<String, dynamic> j) => LogEntry(
        id: j['id'] as String,
        date: DateTime.parse(j['date'] as String),
        amount: (j['amount'] as int?) ?? 1,
        kind: (j['kind'] as int?) ?? 0,
        note: (j['note'] as String?) ?? '',
      );
}