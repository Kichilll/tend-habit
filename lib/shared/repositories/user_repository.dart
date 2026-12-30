import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

abstract class UserRepository {
  Future<UserModel?> getUser(String userId);
  Stream<UserModel?> watchUser(String userId);
  Future<void> saveUser(UserModel user);
}

class FirestoreUserRepository implements UserRepository {
  final FirebaseFirestore _firestore;

  FirestoreUserRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _userDocRef(String userId) {
    return _firestore.collection('users').doc(userId);
  }

  @override
  Future<UserModel?> getUser(String userId) async {
    final doc = await _userDocRef(userId).get();
    if (!doc.exists || doc.data() == null) return null;
    return UserModel.fromMap(doc.data()!, doc.id);
  }

  @override
  Stream<UserModel?> watchUser(String userId) {
    return _userDocRef(userId).snapshots().map((doc) {
      if (!doc.exists || doc.data() == null) return null;
      return UserModel.fromMap(doc.data()!, doc.id);
    });
  }

  @override
  Future<void> saveUser(UserModel user) async {
    await _userDocRef(user.id).set(user.toMap(), SetOptions(merge: true));
  }
}
