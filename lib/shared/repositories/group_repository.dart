import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/group_model.dart';

abstract class GroupRepository {
  Stream<List<GroupModel>> watchGroups(String userId);
  Future<void> saveGroup(GroupModel group);
  Future<void> deleteGroup(String userId, String groupId);
}

class FirestoreGroupRepository implements GroupRepository {
  final FirebaseFirestore _firestore;

  FirestoreGroupRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _userGroupsRef(String userId) {
    return _firestore.collection('users').doc(userId).collection('groups');
  }

  @override
  Stream<List<GroupModel>> watchGroups(String userId) {
    return _userGroupsRef(userId)
        .orderBy('orderIndex')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => GroupModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  @override
  Future<void> saveGroup(GroupModel group) async {
    final docRef = _userGroupsRef(group.userId).doc(group.id.isEmpty ? null : group.id);
    final data = group.copyWith(id: docRef.id).toMap();
    await docRef.set(data, SetOptions(merge: true));
  }

  @override
  Future<void> deleteGroup(String userId, String groupId) async {
    await _userGroupsRef(userId).doc(groupId).delete();
  }
}
