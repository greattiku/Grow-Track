// import 'package:smart_habit_tracker/Authentication/auth_service.dart';
// import 'package:smart_habit_tracker/Authentication/user_model.dart';



// class SignInResponse {
//   final bool success;
//   final String? code;
//   final String? message;
//   final User? user;
//   final String? token;

//   SignInResponse({
//     required this.success,
//     this.code,
//     this.message,
//     this.user,
//     this.token,
//   });

//   factory SignInResponse.fromJson(Map<String, dynamic> json) {
//     final data = json['data'] ?? json;
//     User? user;
//     if (data is Map && data['user'] != null) {
//       user = User.fromJson(data['user']);
//     }
//     return SignInResponse(
//       success: json['success'] ?? false,
//       code: json['code'],
//       message: json['message'],
//       user: user,
//       token: (data is Map) ? (data['token'] as String?) : null,
//     );
//   }
// }


class SignUpResponse {
  final bool success;
  final String? code;
  final String? message;
  final String? accessToken;
  final String? refreshToken;

  SignUpResponse({
    required this.success,
    this.code,
    this.message,
    this.accessToken,
    this.refreshToken,
  });

  factory SignUpResponse.fromJson(Map<String, dynamic> json) {
    return SignUpResponse(
      success: json["success"] ?? false,
      code: json["code"],
      message: json["message"],
      accessToken: json["accessToken"],
      refreshToken: json["refreshToken"],
    );
  }
}


class SignInResponse {
  final bool success;
  final String? code;
  final String? message;
  final String? accessToken;
  final String? refreshToken;

  SignInResponse({
    required this.success,
    this.code,
    this.message,
    this.accessToken,
    this.refreshToken,
  });

  factory SignInResponse.fromJson(Map<String, dynamic> json) {
    return SignInResponse(
      success: json["success"] ?? false,
      code: json["code"],
      message: json["message"],
      accessToken: json["accessToken"],
      refreshToken: json["refreshToken"],
    );
  }
}
