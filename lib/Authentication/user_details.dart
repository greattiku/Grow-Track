class UserDetails {
  final int id;
  final String fullName;
  final String email;
  final DateTime createdAt;

  UserDetails({
    required this.id,
    required this.fullName,
    required this.email,
    required this.createdAt,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      id: json['id'],
      fullName: json['fullName'],
      email: json['email'],
      createdAt: DateTime.parse(json['created_at']),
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