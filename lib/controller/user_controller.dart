import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final CollectionReference _usersCollection =
      FirebaseFirestore.instance.collection('users');

  Stream<QuerySnapshot> StreamUsers() {
    return _usersCollection
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> createUsers({
    required String name,
    required String description,
  }) async {
    await _usersCollection.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}