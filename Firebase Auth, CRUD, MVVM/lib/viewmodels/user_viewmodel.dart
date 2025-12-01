import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class UserViewModel extends ChangeNotifier {
  final UserService _service = UserService();

  // Stream of users
  Stream<List<UserModel>> get users => _service.getUsers();

  // Add user
  Future<void> addUser(String name, String age) async {
    if (name.isEmpty || age.isEmpty) return;
    final user = UserModel(name: name, age: int.tryParse(age) ?? 0);
    await _service.addUser(user);
  }

  // Update user
  Future<void> updateUser(String id, String name, String age) async {
    if (id.isEmpty || name.isEmpty || age.isEmpty) return;
    final user = UserModel(id: id, name: name, age: int.tryParse(age) ?? 0);
    await _service.updateUser(user);
  }

  // Delete user
  Future<void> deleteUser(String id) async {
    if (id.isEmpty) return;
    await _service.deleteUser(id);
  }
}
