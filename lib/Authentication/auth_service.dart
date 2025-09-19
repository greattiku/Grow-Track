import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smart_habit_tracker/Authentication/token_storage.dart';
import 'package:smart_habit_tracker/Authentication/user_details.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';
import 'package:smart_habit_tracker/Authentication/responses.dart';


class AuthService {
  final String baseUrl =
      "https://smart-habit-be.onrender.com"; // 🔑 replace with your API


//   Future<SignInResponse> signIn(String email, String password) async {
//   try {
//     print("👉 Sending signin request to: $baseUrl/auth/login");
//     print("👉 Payload: {email: $email, password: $password}");

//     final response = await http
//         .post(
//           Uri.parse("$baseUrl/auth/login"),
//           headers: {"Content-Type": "application/json"},
//           body: jsonEncode({
//             "email": email,
//             "password": password,
//           }),
//         )
//         .timeout(const Duration(seconds: 5));

//     print("✅ Response status: ${response.statusCode}");
//     print("✅ Raw response body: ${response.body}");

//     final data = jsonDecode(response.body);

//     if (response.statusCode == 200) {
//       print("🎉 Signin success: $data");
//       return SignInResponse.fromJson(data);
//     } else if (response.statusCode == 422) {
//       print("⚠ Validation error: $data");
//       return SignInResponse.fromValidationError(data);
//     } else {
//       print("❌ Signin failed with code ${response.statusCode}");
//       return SignInResponse.failure(
//         data["message"] ?? "Sign in failed",
//         code: data["code"] ?? "SIGNIN_FAILED",
//       );
//     }
//   } on TimeoutException {
//     print("⏳ Signin request timed out");
//     return SignInResponse.failure("Request timed out.", code: "TIMEOUT");
//   } catch (e, stack) {
//     print("💥 Unexpected signin error: $e");
//     print(stack);
//     return SignInResponse.failure("Unexpected error: $e", code: "ERROR");
//   }
// }

Future<SignUpResponse> signUp(User user) async {
  try {
    print("👉 Sending signup request to: $baseUrl/auth/register");
    print("👉 Payload: ${user.toJson()}");

    final response = await http
        .post(
          Uri.parse("$baseUrl/auth/register"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(user.toJson()),
        )
       .timeout(const Duration(seconds: 20));

    print("✅ Response status: ${response.statusCode}");
    print("✅ Raw response body: ${response.body}");

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      print("🎉 Signup success: $data");
      return SignUpResponse.fromJson(data);
    } else if (response.statusCode == 422) {
      print("⚠ Validation error: $data");
      return SignUpResponse.fromValidationError(data);
    } else {
      print("❌ Signup failed with code ${response.statusCode}");
      return SignUpResponse.failure(
        data["message"] ?? "Sign up failed",
        code: data["code"] ?? "SIGNUP_FAILED",
      );
    }
  } on TimeoutException {
    print("⏳ Signup request timed out");
    return SignUpResponse.failure("Request timed out.", code: "TIMEOUT");
  } catch (e, stack) {
    print("💥 Unexpected signup error: $e");
    print(stack);
    return SignUpResponse.failure("Unexpected error: $e", code: "ERROR");
  }
}

 /// 🔵 Sign In
  Future<SignInResponse> signIn(String email, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/auth/login"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"email": email, "password": password}),
          );
          //.timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // ✅ Save JWT Token locally
        if (data["token"] != null) {
          await TokenStorage.saveToken(data["token"]);
        }

        return SignInResponse.fromJson(data);
      } else {
        return SignInResponse(
          success: false,
          code: "SIGNIN_FAILED",
          message: data["message"] ?? "Sign in failed",
        );
      }
    } on TimeoutException {
      return SignInResponse(
        success: false,
        code: "TIMEOUT",
        message: "Request timed out",
      );
    } catch (e) {
      return SignInResponse(
        success: false,
        code: "ERROR",
        message: "Unexpected error: $e",
      );
    }
  }

  /// 👤 Get User Details (Protected)
  // Future<UserDetails?> getUserDetails() async {
  //   try {
  //     final token = await TokenStorage.getToken();

  //     final response = await http.get(
  //       Uri.parse("$baseUrl/auth/me"),
  //       headers: {
  //         "Content-Type": "application/json",
  //         "Authorization": "Bearer $token",
  //       },
  //     ).timeout(const Duration(seconds: 15));

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       return UserDetails.fromJson(data);
  //     } else {
  //       print("❌ Failed: ${response.body}");
  //       return null;
  //     }
  //   } catch (e) {
  //     print("⚠️ Error: $e");
  //     return null;
  //   }
  // }
   Future<UserDetailsResponse> getUserDetails() async {
    try {
      final token = await TokenStorage.getToken(); // 🔑 fetch JWT
      if (token == null) {
        return UserDetailsResponse.error("No token found. Please log in again.");
      }

      final response = await http
          .get(
            Uri.parse("$baseUrl/auth/me"),
            headers: {
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return UserDetailsResponse.success(UserDetails.fromJson(data));
      } else {
        final error = jsonDecode(response.body);
        return UserDetailsResponse.error(error["detail"] ?? "Failed to fetch user details.");
      }
    } on TimeoutException {
      return UserDetailsResponse.error("Request timed out. Please try again.");
    } catch (e) {
      return UserDetailsResponse.error("Unexpected error: $e");
    }
  }

  
  // 🔹 SEND OTP
  // -------------------------------
  Future<Map<String, dynamic>> sendOtp(String email) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/send-otp"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"email": email}),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return {"success": true, "message": "OTP sent to $email"};
      } else {
        return {
          "success": false,
          "message": "Failed to send OTP (status ${response.statusCode})",
        };
      }
    } catch (e) {
      return {"success": false, "message": "Error: $e"};
    }
  }

  // -------------------------------
  // 🔹 VERIFY OTP
  // -------------------------------
  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/verify-otp"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"email": email, "otp": otp}),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return {"success": true, "message": "OTP verified successfully"};
      } else {
        return {
          "success": false,
          "message": "Invalid or expired OTP (status ${response.statusCode})",
        };
      }
    } catch (e) {
      return {"success": false, "message": "Error: $e"};
    }
  }

  // -------------------------------
  // 🔹 RESET PASSWORD
  // -------------------------------
  Future<Map<String, dynamic>> resetPassword(
    String email,
    String newPassword,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/reset-password"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"email": email, "newPassword": newPassword}),
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return {"success": true, "message": "Password reset successful"};
      } else {
        return {
          "success": false,
          "message": "Failed to reset password (status ${response.statusCode})",
        };
      }
    } catch (e) {
      return {"success": false, "message": "Error: $e"};
    }
  }
}
