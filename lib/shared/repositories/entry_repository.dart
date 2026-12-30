import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/entry_model.dart';

abstract class EntryRepository {
  Stream<List<EntryModel>> watchEntriesForDate(String userId, String date);
  Stream<List<EntryModel>> watchEntriesForHabit(String userId, String habitId);
  Future<void> saveEntry(EntryModel entry);
  Future<void> deleteEntry(String userId, String entryId);
}

class FirestoreEntryRepository implements EntryRepository {
  final FirebaseFirestore _firestore;

  FirestoreEntryRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _userEntriesRef(String userId) {
    return _firestore.collection('users').doc(userId).collection('entries');
  }

  @override
  Stream<List<EntryModel>> watchEntriesForDate(String userId, String date) {
    return _userEntriesRef(userId)
        .where('date', isEqualTo: date)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => EntryModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  @override
  Stream<List<EntryModel>> watchEntriesForHabit(String userId, String habitId) {
    return _userEntriesRef(userId)
        .where('habitId', isEqualTo: habitId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => EntryModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  @override
  Future<void> saveEntry(EntryModel entry) async {
    final docRef = _userEntriesRef(entry.userId).doc(entry.id.isEmpty ? null : entry.id);
    final data = entry.copyWith(id: docRef.id).toMap();
    await docRef.set(data, SetOptions(merge: true));
  }

  @override
  Future<void> deleteEntry(String userId, String entryId) async {
    await _userEntriesRef(userId).doc(entryId).delete();
  }
}
