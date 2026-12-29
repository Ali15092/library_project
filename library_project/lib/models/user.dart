class User {
  final String phone;
  final String name;
  final bool isAdmin;

  User({required this.phone, this.name = '', this.isAdmin = false});
  factory User.fromJson(jsonData) {
    return User(
      phone: jsonData['phone'],
      name: jsonData['name'],
      isAdmin: jsonData['is_admin'] == 1 || jsonData['is_admin'] == true,
    );
  }
}
