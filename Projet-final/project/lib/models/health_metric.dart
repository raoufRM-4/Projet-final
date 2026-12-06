class HealthMetric {
  final String id;
  final String type;
  final double value;
  final DateTime date;
  final String note;

  HealthMetric({
    required this.id,
    required this.type,
    required this.value,
    required this.date,
    this.note = '',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'value': value,
        'date': date.toIso8601String(),
        'note': note,
      };

  factory HealthMetric.fromJson(Map<String, dynamic> json) => HealthMetric(
        id: json['id'],
        type: json['type'],
        value: (json['value'] as num).toDouble(),
        date: DateTime.parse(json['date']),
        note: json['note'] ?? '',
      );
}
