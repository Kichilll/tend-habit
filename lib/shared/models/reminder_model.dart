class ReminderModel {
  final String id;
  final String habitId;
  final String userId;
  final String timeOfDay; // HH:mm format, e.g. "08:30"
  final List<int> daysOfWeek; // 1=Mon..7=Sun
  final bool isEnabled;

  const ReminderModel({
    required this.id,
    required this.habitId,
    required this.userId,
    required this.timeOfDay,
    this.daysOfWeek = const [1, 2, 3, 4, 5, 6, 7],
    this.isEnabled = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'habitId': habitId,
      'userId': userId,
      'timeOfDay': timeOfDay,
      'daysOfWeek': daysOfWeek,
      'isEnabled': isEnabled,
    };
  }

  factory ReminderModel.fromMap(Map<String, dynamic> map, String docId) {
    return ReminderModel(
      id: docId.isNotEmpty ? docId : (map['id'] ?? ''),
      habitId: map['habitId'] ?? '',
      userId: map['userId'] ?? '',
      timeOfDay: map['timeOfDay'] ?? '09:00',
      daysOfWeek: List<int>.from(map['daysOfWeek'] ?? [1, 2, 3, 4, 5, 6, 7]),
      isEnabled: map['isEnabled'] ?? true,
    );
  }

  ReminderModel copyWith({
    String? id,
    String? habitId,
    String? userId,
    String? timeOfDay,
    List<int>? daysOfWeek,
    bool? isEnabled,
  }) {
    return ReminderModel(
      id: id ?? this.id,
      habitId: habitId ?? this.habitId,
      userId: userId ?? this.userId,
      timeOfDay: timeOfDay ?? this.timeOfDay,
      daysOfWeek: daysOfWeek ?? this.daysOfWeek,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}
