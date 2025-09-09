import 'package:smart_habit_tracker/Authentication/auth_service.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';

class SignUpResponse {
  final bool success;
  final String? code;
  final String? message;
  final User? user;
  final String? token; // optional if backend returns auth token

  SignUpResponse({
    required this.success,
    this.code,
    this.message,
    this.user,
    this.token,
  });

  factory SignUpResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    User? user;
    if (data is Map<String, dynamic>) {
      if (data['user'] is Map<String, dynamic>) {
        user = User.fromJson(data['user'] as Map<String, dynamic>);
      } else {
        // Sometimes backend puts user fields directly in "data"
        user = User.fromJson(data);
      }
    }

    return SignUpResponse(
      success: json['success'] ?? false,
      code: json['code'],
      message: json['message'],
      user: user,
      token: (data is Map<String, dynamic>) ? data['token'] as String? : null,
    );
  }
}

class SignInResponse {
  final bool success;
  final String? code;
  final String? message;
  final User? user;
  final String? token;

  SignInResponse({
    required this.success,
    this.code,
    this.message,
    this.user,
    this.token,
  });

  factory SignInResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    User? user;
    if (data is Map && data['user'] != null) {
      user = User.fromJson(data['user']);
    }
    return SignInResponse(
      success: json['success'] ?? false,
      code: json['code'],
      message: json['message'],
      user: user,
      token: (data is Map) ? (data['token'] as String?) : null,
    );
  }
}
