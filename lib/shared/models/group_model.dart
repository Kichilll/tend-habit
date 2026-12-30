class GroupModel {
  final String id;
  final String userId;
  final String name;
  final String colorHex;
  final String icon;
  final int orderIndex;

  const GroupModel({
    required this.id,
    required this.userId,
    required this.name,
    this.colorHex = '1B6A50',
    this.icon = 'grid_view',
    this.orderIndex = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'colorHex': colorHex,
      'icon': icon,
      'orderIndex': orderIndex,
    };
  }

  factory GroupModel.fromMap(Map<String, dynamic> map, String docId) {
    return GroupModel(
      id: docId.isNotEmpty ? docId : (map['id'] ?? ''),
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      colorHex: map['colorHex'] ?? '1B6A50',
      icon: map['icon'] ?? 'grid_view',
      orderIndex: map['orderIndex'] ?? 0,
    );
  }

  GroupModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? colorHex,
    String? icon,
    int? orderIndex,
  }) {
    return GroupModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      colorHex: colorHex ?? this.colorHex,
      icon: icon ?? this.icon,
      orderIndex: orderIndex ?? this.orderIndex,
    );
  }
}
