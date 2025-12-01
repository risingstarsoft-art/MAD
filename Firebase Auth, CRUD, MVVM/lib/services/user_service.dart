import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class UserService {
  final CollectionReference users =
  FirebaseFirestore.instance.collection("users");

  // CREATE
  Future<void> addUser(UserModel user) async {
    await users.add(user.toMap());
  }

  // READ (Stream)
  Stream<List<UserModel>> getUsers() {
    return users.snapshots().map((snapshot) {
      print("Docs fetched: ${snapshot.docs.length}"); // DEBUG
      return snapshot.docs.map((doc) {
        final data = doc.data();
        print("Raw doc data: $data"); // DEBUG
        return UserModel.fromMap(doc.id, Map<String, dynamic>.from(data as Map));
      }).toList();
    });
  }

  // UPDATE
  Future<void> updateUser(UserModel user) async {
    await users.doc(user.id).update(user.toMap());
  }

  // DELETE
  Future<void> deleteUser(String id) async {
    await users.doc(id).delete();
  }
}
