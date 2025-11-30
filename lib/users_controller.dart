import 'package:cloud_firestore/cloud_firestore.dart';

class UsersController {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  // Stream real-time
  Stream<List<Map<String, dynamic>>> streamUsers() {
    return users.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return {
          "id": doc.id,
          "name": doc["name"],
          "description": doc["description"],
        };
      }).toList();
    });
  }

  // Create user
  Future<void> createUser(Map<String, dynamic> data) async {
    await users.add(data);
  }
}