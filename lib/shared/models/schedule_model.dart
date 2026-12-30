enum ScheduleFrequency { daily, weekly, monthly, custom }

class ScheduleModel {
  final String habitId;
  final ScheduleFrequency frequency;
  final int targetDaysPerPeriod;
  final List<int> repeatDaysOfWeek;
  final List<int> repeatDatesOfMonth;
  final int intervalDays;
  final DateTime startDate;
  final bool countFromLastCompletion;

  const ScheduleModel({
    required this.habitId,
    this.frequency = ScheduleFrequency.daily,
    this.targetDaysPerPeriod = 7,
    this.repeatDaysOfWeek = const [1, 2, 3, 4, 5, 6, 7],
    this.repeatDatesOfMonth = const [],
    this.intervalDays = 1,
    required this.startDate,
    this.countFromLastCompletion = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'habitId': habitId,
      'frequency': frequency.name,
      'targetDaysPerPeriod': targetDaysPerPeriod,
      'repeatDaysOfWeek': repeatDaysOfWeek,
      'repeatDatesOfMonth': repeatDatesOfMonth,
      'intervalDays': intervalDays,
      'startDate': startDate.toIso8601String(),
      'countFromLastCompletion': countFromLastCompletion,
    };
  }

  factory ScheduleModel.fromMap(Map<String, dynamic> map, String habitIdDoc) {
    return ScheduleModel(
      habitId: habitIdDoc.isNotEmpty ? habitIdDoc : (map['habitId'] ?? ''),
      frequency: ScheduleFrequency.values.firstWhere(
        (e) => e.name == map['frequency'],
        orElse: () => ScheduleFrequency.daily,
      ),
      targetDaysPerPeriod: map['targetDaysPerPeriod'] ?? 7,
      repeatDaysOfWeek: List<int>.from(map['repeatDaysOfWeek'] ?? [1, 2, 3, 4, 5, 6, 7]),
      repeatDatesOfMonth: List<int>.from(map['repeatDatesOfMonth'] ?? []),
      intervalDays: map['intervalDays'] ?? 1,
      startDate: map['startDate'] != null
          ? DateTime.parse(map['startDate'])
          : DateTime.now(),
      countFromLastCompletion: map['countFromLastCompletion'] ?? false,
    );
  }

  ScheduleModel copyWith({
    String? habitId,
    ScheduleFrequency? frequency,
    int? targetDaysPerPeriod,
    List<int>? repeatDaysOfWeek,
    List<int>? repeatDatesOfMonth,
    int? intervalDays,
    DateTime? startDate,
    bool? countFromLastCompletion,
  }) {
    return ScheduleModel(
      habitId: habitId ?? this.habitId,
      frequency: frequency ?? this.frequency,
      targetDaysPerPeriod: targetDaysPerPeriod ?? this.targetDaysPerPeriod,
      repeatDaysOfWeek: repeatDaysOfWeek ?? this.repeatDaysOfWeek,
      repeatDatesOfMonth: repeatDatesOfMonth ?? this.repeatDatesOfMonth,
      intervalDays: intervalDays ?? this.intervalDays,
      startDate: startDate ?? this.startDate,
      countFromLastCompletion:
          countFromLastCompletion ?? this.countFromLastCompletion,
    );
  }
}
