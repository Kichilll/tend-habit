import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/habit_model.dart';

abstract class HabitRepository {
  Stream<List<HabitModel>> watchHabits(String userId);
  Future<void> saveHabit(HabitModel habit);
  Future<void> deleteHabit(String userId, String habitId);
  Future<void> archiveHabit(String userId, String habitId, bool archive);
}

class FirestoreHabitRepository implements HabitRepository {
  final FirebaseFirestore _firestore;

  FirestoreHabitRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _userHabitsRef(String userId) {
    return _firestore.collection('users').doc(userId).collection('habits');
  }

  @override
  Stream<List<HabitModel>> watchHabits(String userId) {
    return _userHabitsRef(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => HabitModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  @override
  Future<void> saveHabit(HabitModel habit) async {
    final docRef = _userHabitsRef(habit.userId).doc(habit.id.isEmpty ? null : habit.id);
    final data = habit.copyWith(id: docRef.id).toMap();
    await docRef.set(data, SetOptions(merge: true));
  }

  @override
  Future<void> deleteHabit(String userId, String habitId) async {
    await _userHabitsRef(userId).doc(habitId).delete();
  }

  @override
  Future<void> archiveHabit(String userId, String habitId, bool archive) async {
    await _userHabitsRef(userId).doc(habitId).update({'isArchived': archive});
  }
}
