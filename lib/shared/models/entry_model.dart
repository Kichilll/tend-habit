enum EntryStatus { completed, partial, skipped, failed }

class EntryModel {
  final String id;
  final String habitId;
  final String userId;
  final String date; // YYYY-MM-DD
  final double value;
  final EntryStatus status;
  final DateTime? completedAt;

  const EntryModel({
    required this.id,
    required this.habitId,
    required this.userId,
    required this.date,
    this.value = 1.0,
    this.status = EntryStatus.completed,
    this.completedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'habitId': habitId,
      'userId': userId,
      'date': date,
      'value': value,
      'status': status.name,
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  factory EntryModel.fromMap(Map<String, dynamic> map, String docId) {
    return EntryModel(
      id: docId.isNotEmpty ? docId : (map['id'] ?? ''),
      habitId: map['habitId'] ?? '',
      userId: map['userId'] ?? '',
      date: map['date'] ?? '',
      value: (map['value'] as num?)?.toDouble() ?? 1.0,
      status: EntryStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => EntryStatus.completed,
      ),
      completedAt: map['completedAt'] != null
          ? DateTime.parse(map['completedAt'])
          : null,
    );
  }

  EntryModel copyWith({
    String? id,
    String? habitId,
    String? userId,
    String? date,
    double? value,
    EntryStatus? status,
    DateTime? completedAt,
  }) {
    return EntryModel(
      id: id ?? this.id,
      habitId: habitId ?? this.habitId,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      value: value ?? this.value,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
