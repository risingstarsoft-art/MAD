class UserModel {
  String? id;
  String name;
  int age;

  UserModel({this.id, required this.name, required this.age});

  // Convert UserModel -> Map<String, dynamic>
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "age": age,
    };
  }

  // Convert Map<String, dynamic> -> UserModel
  factory UserModel.fromMap(String id, Map<String, dynamic> map) {
    return UserModel(
      id: id,
      name: map["name"] ?? "No Name",
      age: map["age"] != null ? int.tryParse(map["age"].toString()) ?? 0 : 0,
    );
  }
}
