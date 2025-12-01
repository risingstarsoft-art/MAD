import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_viewmodel.dart';
import '../models/user_model.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();
  String? selectedUserId; // Store the user being edited

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<UserViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Firebase MVVM CRUD")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            // Name & Age Fields
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: ageCtrl,
              decoration: const InputDecoration(labelText: "Age"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                // ADD Button
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      vm.addUser(nameCtrl.text, ageCtrl.text);
                      nameCtrl.clear();
                      ageCtrl.clear();
                      selectedUserId = null;
                    },
                    child: const Text("Add User"),
                  ),
                ),
                const SizedBox(width: 10),
                // UPDATE Button
                Expanded(
                  child: ElevatedButton(
                    onPressed: selectedUserId != null
                        ? () {
                      vm.updateUser(
                          selectedUserId!, nameCtrl.text, ageCtrl.text);
                      nameCtrl.clear();
                      ageCtrl.clear();
                      selectedUserId = null;
                    }
                        : null,
                    child: const Text("Update User"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // User List
            Expanded(
              child: StreamBuilder<List<UserModel>>(
                stream: vm.users,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  }

                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final users = snapshot.data!;
                  if (users.isEmpty) {
                    return const Center(child: Text("No users found"));
                  }

                  return ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final u = users[index];

                      return ListTile(
                        title: Text(u.name),
                        subtitle: Text("Age: ${u.age}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // EDIT: populate fields, set selectedUserId
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                nameCtrl.text = u.name;
                                ageCtrl.text = u.age.toString();
                                setState(() {
                                  selectedUserId = u.id;
                                });
                              },
                            ),
                            // DELETE
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                vm.deleteUser(u.id!);
                                if (selectedUserId == u.id) {
                                  nameCtrl.clear();
                                  ageCtrl.clear();
                                  selectedUserId = null;
                                }
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
