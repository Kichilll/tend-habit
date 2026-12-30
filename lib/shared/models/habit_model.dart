enum HabitIntent { build, quit }

enum TrackingType { yesNo, count, timer, checklist }

class HabitModel {
  final String id;
  final String userId;
  final String name;
  final HabitIntent intent;
  final TrackingType trackingType;
  final String icon;
  final String colorHex;
  final double targetValue;
  final String unit;
  final String? groupId;
  final bool isArchived;
  final DateTime createdAt;

  const HabitModel({
    required this.id,
    required this.userId,
    required this.name,
    this.intent = HabitIntent.build,
    this.trackingType = TrackingType.yesNo,
    required this.icon,
    required this.colorHex,
    this.targetValue = 1.0,
    this.unit = '',
    this.groupId,
    this.isArchived = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'intent': intent.name,
      'trackingType': trackingType.name,
      'icon': icon,
      'colorHex': colorHex,
      'targetValue': targetValue,
      'unit': unit,
      'groupId': groupId,
      'isArchived': isArchived,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory HabitModel.fromMap(Map<String, dynamic> map, String docId) {
    return HabitModel(
      id: docId.isNotEmpty ? docId : (map['id'] ?? ''),
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      intent: HabitIntent.values.firstWhere(
        (e) => e.name == map['intent'],
        orElse: () => HabitIntent.build,
      ),
      trackingType: TrackingType.values.firstWhere(
        (e) => e.name == map['trackingType'],
        orElse: () => TrackingType.yesNo,
      ),
      icon: map['icon'] ?? 'eco',
      colorHex: map['colorHex'] ?? '1B6A50',
      targetValue: (map['targetValue'] as num?)?.toDouble() ?? 1.0,
      unit: map['unit'] ?? '',
      groupId: map['groupId'],
      isArchived: map['isArchived'] ?? false,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }

  HabitModel copyWith({
    String? id,
    String? userId,
    String? name,
    HabitIntent? intent,
    TrackingType? trackingType,
    String? icon,
    String? colorHex,
    double? targetValue,
    String? unit,
    String? groupId,
    bool? isArchived,
    DateTime? createdAt,
  }) {
    return HabitModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      intent: intent ?? this.intent,
      trackingType: trackingType ?? this.trackingType,
      icon: icon ?? this.icon,
      colorHex: colorHex ?? this.colorHex,
      targetValue: targetValue ?? this.targetValue,
      unit: unit ?? this.unit,
      groupId: groupId ?? this.groupId,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
