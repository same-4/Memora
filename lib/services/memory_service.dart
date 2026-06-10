import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/memory_model.dart';

class MemoryService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<void> createMemory(
      MemoryModel memory,
      ) async {

    await _firestore
        .collection("memories")
        .doc(memory.memoryId)
        .set(memory.toMap());
  }

  Stream<List<MemoryModel>>
  getMemories(String uid) {

    return _firestore
        .collection("memories")
        .where(
          "userId",
          isEqualTo: uid,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs.map((doc) {

        return MemoryModel.fromMap(
          doc.data(),
        );

      }).toList();
    });
  }

  Future<void> deleteMemory(
      String id,
      ) async {

    await _firestore
        .collection("memories")
        .doc(id)
        .delete();
  }

  Future<void> updateMemory(
      MemoryModel memory,
      ) async {

    await _firestore
        .collection("memories")
        .doc(memory.memoryId)
        .update(memory.toMap());
  }
}