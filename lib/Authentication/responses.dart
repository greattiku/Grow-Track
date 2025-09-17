// import 'package:smart_habit_tracker/Authentication/auth_service.dart';
// import 'package:smart_habit_tracker/Authentication/user_model.dart';



class SignUpResponse {
  final bool success;
  final String? code;
  final String? message;

  SignUpResponse({
    required this.success,
    this.code,
    this.message,
  });

  /// ✅ Factory constructor for successful signup (200 response)
  factory SignUpResponse.fromJson(Map<String, dynamic> json) {
    return SignUpResponse(
      success: json["success"] ?? true, // default true if missing
      code: json["code"],
      message: json["message"],
    );
  }

  /// ✅ Factory for validation errors (422 response)
  factory SignUpResponse.fromValidationError(Map<String, dynamic> json) {
    String errorMessage = "Validation failed.";
    if (json["detail"] != null && json["detail"] is List && json["detail"].isNotEmpty) {
      errorMessage = json["detail"][0]["msg"] ?? errorMessage;
    }
    return SignUpResponse(
      success: false,
      code: "VALIDATION_ERROR",
      message: errorMessage,
    );
  }

  /// ✅ Factory for generic failures
  factory SignUpResponse.failure(String message, {String? code}) {
    return SignUpResponse(
      success: false,
      code: code ?? "ERROR",
      message: message,
    );
  }
}

class SignInResponse {
  final bool success;
  final String? code;
  final String? message;
  final String? token;

  SignInResponse({
    required this.success,
    this.code,
    this.message,
    this.token,
  });

  /// Success response from backend
  factory SignInResponse.fromJson(Map<String, dynamic> json) {
    return SignInResponse(
      success: json["success"] ?? true,
      code: json["code"],
      message: json["message"],
      token: json["token"], // backend should send JWT here
    );
  }

  /// Validation error response
  factory SignInResponse.fromValidationError(Map<String, dynamic> json) {
    final detail = json["detail"];
    String message = "Validation error";

    if (detail is List && detail.isNotEmpty) {
      message = detail.first["msg"] ?? "Invalid input";
    }

    return SignInResponse(
      success: false,
      code: "VALIDATION_ERROR",
      message: message,
    );
  }

  /// Failure response (custom)
  factory SignInResponse.failure(String message, {String? code}) {
    return SignInResponse(
      success: false,
      code: code ?? "SIGNIN_FAILED",
      message: message,
    );
  }
}