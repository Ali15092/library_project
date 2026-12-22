class User {
  final String phone;
  final String password;
  final String name;
  final bool isAdmin;

  User({required this.phone, required this.password,  this.name='',  this.isAdmin=false});
  factory User.fromJson(jsonData) {
    return User(phone: jsonData['phone'], password: jsonData['password'], name: jsonData['name'], isAdmin: jsonData['isAdmin']);
  }
}
