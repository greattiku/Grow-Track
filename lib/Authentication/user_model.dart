class User {
  final String fullName;
  final String email;
  final String password;

  User({required this.fullName, required this.email, required this.password});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      fullName: json['full_name'],
      email: json['email'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'full_name': fullName, 'email': email, 'password': password};
  }
}
