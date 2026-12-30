enum SharePermission { read, write }

class ShareModel {
  final String id;
  final String ownerUserId;
  final String sharedWithUserId;
  final SharePermission permission;
  final DateTime createdAt;

  const ShareModel({
    required this.id,
    required this.ownerUserId,
    required this.sharedWithUserId,
    this.permission = SharePermission.read,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ownerUserId': ownerUserId,
      'sharedWithUserId': sharedWithUserId,
      'permission': permission.name,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ShareModel.fromMap(Map<String, dynamic> map, String docId) {
    return ShareModel(
      id: docId.isNotEmpty ? docId : (map['id'] ?? ''),
      ownerUserId: map['ownerUserId'] ?? '',
      sharedWithUserId: map['sharedWithUserId'] ?? '',
      permission: SharePermission.values.firstWhere(
        (e) => e.name == map['permission'],
        orElse: () => SharePermission.read,
      ),
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }

  ShareModel copyWith({
    String? id,
    String? ownerUserId,
    String? sharedWithUserId,
    SharePermission? permission,
    DateTime? createdAt,
  }) {
    return ShareModel(
      id: id ?? this.id,
      ownerUserId: ownerUserId ?? this.ownerUserId,
      sharedWithUserId: sharedWithUserId ?? this.sharedWithUserId,
      permission: permission ?? this.permission,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
