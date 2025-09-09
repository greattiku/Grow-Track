import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smart_habit_tracker/Authentication/user_model.dart';
import 'package:smart_habit_tracker/Authentication/signin_response.dart';

// class AuthService {
//   final String baseUrl = "https://yourapi.com"; // replace with your backend url

//   final Map<String, String> _headers = {"Content-Type": "application/json"};

//   // ---------------- SIGN UP ----------------
//   Future<SignUpResponse> signUp(User user) async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/signup"),
//       headers: _headers,
//       body: jsonEncode(user.toJson()),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return SignUpResponse.fromJson(data);
//     }
//     return SignUpResponse(
//       success: false,
//       code: "UNKNOWN_ERROR",
//       message: "Failed with status ${response.statusCode}",
//     );
//   }

//   // ---------------- SIGN IN ----------------
//   Future<SignInResponse> signIn(String email, String password) async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/signin"),
//       headers: _headers,
//       body: jsonEncode({"email": email, "password": password}),
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return SignInResponse.fromJson(data);
//     }
//     return SignInResponse(
//       success: false,
//       code: "UNKNOWN_ERROR",
//       message: "Failed with status ${response.statusCode}",
//     );
//   }

//   // ---------------- SEND OTP ----------------
//   Future<Map<String, dynamic>> sendOtp(String email) async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/send-otp"),
//       headers: _headers,
//       body: jsonEncode({"email": email}),
//     );

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body);
//     }
//     return {
//       "success": false,
//       "code": "UNKNOWN_ERROR",
//       "message": "Failed with status ${response.statusCode}",
//     };
//   }

//   Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/verify-otp"),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({"email": email, "otp": otp}),
//     );

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body);
//     } else {
//       return {
//         "success": false,
//         "code": "OTP_FAILED",
//         "message": "Failed with status ${response.statusCode}",
//       };
//     }
//   }

//   // ---------------- RESET PASSWORD ----------------
//   Future<Map<String, dynamic>> resetPassword({
//     required String email,
//     required String newPassword,
//   }) async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/reset-password"),
//       headers: _headers,
//       body: jsonEncode({"email": email, "newPassword": newPassword}),
//     );

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body);
//     }
//     return {
//       "success": false,
//       "code": "UNKNOWN_ERROR",
//       "message": "Failed with status ${response.statusCode}",
//     };
//   }
// }

class AuthService {
  final String baseUrl = "https://yourapi.com"; // replace with your backend url
  final Duration requestTimeout = const Duration(seconds: 15);

  /// 🔹 Generic POST helper with timeout + error handling
  Future<Map<String, dynamic>> _postRequest(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/$endpoint"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode(body),
          )
          .timeout(
            //  const Duration(seconds: 10),
            requestTimeout,
            onTimeout: () {
              throw Exception(
                "Request timed out. Please check your connection.",
              );
            },
          );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "success": false,
          "code": "HTTP_ERROR",
          "message": "Failed with status ${response.statusCode}",
        };
      }
    } catch (e) {
      return {
        "success": false,
        "code": "NETWORK_ERROR",
        "message": e.toString(),
      };
    }
  }

  /// 🔹 Signup
  Future<SignUpResponse> signUp(User user) async {
    final data = await _postRequest("signup", user.toJson());
    return SignUpResponse.fromJson(data);
  }

  /// 🔹 Signin
  Future<SignInResponse> signIn(String email, String password) async {
    final data = await _postRequest("signin", {
      "email": email,
      "password": password,
    });
    return SignInResponse.fromJson(data);
  }

  /// 🔹 Send OTP
  Future<Map<String, dynamic>> sendOtp(String email) async {
    return await _postRequest("send-otp", {"email": email});
  }

  /// 🔹 Verify OTP
  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    return await _postRequest("verify-otp", {"email": email, "otp": otp});
  }

  /// 🔹 Reset password
  Future<Map<String, dynamic>> resetPassword(
    String email,
    String newPassword,
  ) async {
    return await _postRequest("reset-password", {
      "email": email,
      "newPassword": newPassword,
    });
  }
}
