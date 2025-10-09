// class UserDetails {
//   final int id;
//   final String fullName;
//   final String email;
//   final bool isActive;

//   UserDetails({
//     required this.id,
//     required this.fullName,
//     required this.email,
//     required this.isActive,
//   });

//   factory UserDetails.fromJson(Map<String, dynamic> json) {
//     return UserDetails(
//       id: json['id'],
//       fullName: json['full_name'], // 🔑 snake_case from backend
//       email: json['email'],
//       isActive: json['is_active'] ?? false,
//     );
//   }
// }

class UserDetails {
  final int id;
  final String fullName;
  final String email;
  final bool isActive;   // ✅ add this
  final DateTime? createdAt; // make optional since not always returned

  UserDetails({
    required this.id,
    required this.fullName,
    required this.email,
    required this.isActive,
    this.createdAt,
  });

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