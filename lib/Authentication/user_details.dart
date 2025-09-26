

// class UserDetails {
//   final int id;
//   final String fullName;
//   final String email;
//   final bool isActive;   // ✅ add this
//   final DateTime? createdAt; // make optional since not always returned

//   UserDetails({
//     required this.id,
//     required this.fullName,
//     required this.email,
//     required this.isActive,
//     this.createdAt,
//   });

//   factory UserDetails.fromJson(Map<String, dynamic> json) {
//     return UserDetails(
//       id: json['id'],
//       fullName: json['full_name'] ?? json['fullName'] ?? "",
//       email: json['email'] ?? "",
//       isActive: json['is_active'] ?? true,
//       createdAt: json['created_at'] != null
//           ? DateTime.tryParse(json['created_at'])
//           : null,
//     );
//   }
// }





import 'dart:convert';

class UserDetails {
  final int id;
  final String fullName;
  final String email;
  final bool isActive;
  final DateTime? createdAt;

  UserDetails({
    required this.id,
    required this.fullName,
    required this.email,
    required this.isActive,
    this.createdAt,
  });

  /// Create from API JSON (your existing factory)
  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      id: json['id'],
      fullName: json['full_name'] ?? json['fullName'] ?? "",
      email: json['email'] ?? "",
      isActive: json['is_active'] ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  /// ✅ Convert object to Map (for Hive/GetStorage)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'isActive': isActive,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  /// ✅ Restore object from Map
  factory UserDetails.fromMap(Map<String, dynamic> map) {
    return UserDetails(
      id: map['id'] as int,
      fullName: map['fullName'] ?? "",
      email: map['email'] ?? "",
      isActive: map['isActive'] ?? true,
      createdAt:
          map['createdAt'] != null ? DateTime.tryParse(map['createdAt']) : null,
    );
  }

  /// ✅ Convert to JSON string
  String toJson() => json.encode(toMap());

  /// ✅ Restore from JSON string
  factory UserDetails.fromJsonString(String source) =>
      UserDetails.fromMap(json.decode(source));
}

class UserDetailsResponse {
  final bool success;
  final UserDetails? user;
  final String? message;

  UserDetailsResponse({
    required this.success,
    this.user,
    this.message,
  });

  factory UserDetailsResponse.success(UserDetails user) {
    return UserDetailsResponse(success: true, user: user);
  }

  factory UserDetailsResponse.error(String message) {
    return UserDetailsResponse(success: false, message: message);
  }
}