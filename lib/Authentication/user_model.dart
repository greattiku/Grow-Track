// class User {
//   final String fullName;
//   final String email;
//   final String? password;

//   User({required this.fullName, required this.email,  this.password});

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       fullName: json['full_name'],
//       email: json['email'],
//       password: json['password'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {'full_name': fullName, 'email': email, 'password': password};
//   }
// }
import 'package:smart_habit_tracker/Authentication/user_details.dart';

class User {
  final int? id;
  final String fullName;
  final String email;
  final String? password;  // ✅ optional since backend never sends it
  final bool? isActive;

  User({
    this.id,
    required this.fullName,
    required this.email,
    this.password,
    this.isActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      fullName: json["full_name"] ?? "",
      email: json["email"] ?? "",
      password: json["password"], // ✅ may be null
      isActive: json["is_active"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullName,
      "email": email,
      if (password != null) "password": password, // ✅ only send when updating
    };
  }
}

extension UserMapper on User {
  UserDetails toUserDetails() {
    return UserDetails(
      id: id ?? 0,
      fullName: fullName,
      email: email,
      isActive: isActive ?? true,   // ✅ now included
      createdAt: null,              // backend didn’t return it on update
    );
  }
}

