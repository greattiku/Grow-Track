import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:smart_habit_tracker/Authentication/token_storage.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';
import 'package:smart_habit_tracker/Authentication/responses.dart';


// class AuthService {
//   final String baseUrl = "https://yourapi.com"; // replace with your backend url
//   final Duration requestTimeout = const Duration(seconds: 15);

//   /// 🔹 Generic POST helper with timeout + error handling
//   Future<Map<String, dynamic>> _postRequest(
//     String endpoint,
//     Map<String, dynamic> body,
//   ) async {
//     try {
//       final response = await http
//           .post(
//             Uri.parse("$baseUrl/$endpoint"),
//             headers: {"Content-Type": "application/json"},
//             body: jsonEncode(body),
//           )
//           .timeout(
//             //  const Duration(seconds: 10),
//             requestTimeout,
//             onTimeout: () {
//               throw Exception(
//                 "Request timed out. Please check your connection.",
//               );
//             },
//           );

//       if (response.statusCode == 200) {
//         return jsonDecode(response.body);
//       } else {
//         return {
//           "success": false,
//           "code": "HTTP_ERROR",
//           "message": "Failed with status ${response.statusCode}",
//         };
//       }
//     } catch (e) {
//       return {
//         "success": false,
//         "code": "NETWORK_ERROR",
//         "message": e.toString(),
//       };
//     }
//   }

//   /// 🔹 Signup
//   Future<SignUpResponse> signUp(User user) async {
//     final data = await _postRequest("signup", user.toJson());
//     return SignUpResponse.fromJson(data);
//   }

//   /// 🔹 Signin
//   Future<SignInResponse> signIn(String email, String password) async {
//     final data = await _postRequest("signin", {
//       "email": email,
//       "password": password,
//     });
//     return SignInResponse.fromJson(data);
//   }

//   /// 🔹 Send OTP
//   Future<Map<String, dynamic>> sendOtp(String email) async {
//     return await _postRequest("send-otp", {"email": email});
//   }

//   /// 🔹 Verify OTP
//   Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
//     return await _postRequest("verify-otp", {"email": email, "otp": otp});
//   }

//   /// 🔹 Reset password
//   Future<Map<String, dynamic>> resetPassword(
//     String email,
//     String newPassword,
//   ) async {
//     return await _postRequest("reset-password", {
//       "email": email,
//       "newPassword": newPassword,
//     });
//   }
// }


// import 'token_storage.dart';

// class AuthService {
//   final String baseUrl = "https://yourapi.com/api"; // 🔑 change to your API base

//   /// 🔹 Sign Up
//   Future<SignUpResponse> signUp(User user) async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/signup"),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode(user.toJson()),
//     ).timeout(const Duration(seconds: 15));

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);

//       final signUpResponse = SignUpResponse.fromJson(data);

//       // ✅ Save tokens if present
//       if (signUpResponse.accessToken != null &&
//           signUpResponse.refreshToken != null) {
//         await TokenStorage.saveTokens(
//           signUpResponse.accessToken!,
//           signUpResponse.refreshToken!,
//         );
//       }

//       return signUpResponse;
//     } else {
//       return SignUpResponse(
//         success: false,
//         code: "SIGNUP_FAILED",
//         message: "Sign up failed with status ${response.statusCode}",
//       );
//     }
//   }

//   /// 🔹 Sign In
//   Future<SignInResponse> signIn(String email, String password) async {
//     final response = await http.post(
//       Uri.parse("$baseUrl/signin"),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({"email": email, "password": password}),
//     ).timeout(const Duration(seconds: 15));

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);

//       final signInResponse = SignInResponse.fromJson(data);

//       // ✅ Save tokens if present
//       if (signInResponse.accessToken != null &&
//           signInResponse.refreshToken != null) {
//         await TokenStorage.saveTokens(
//           signInResponse.accessToken!,
//           signInResponse.refreshToken!,
//         );
//       }

//       return signInResponse;
//     } else {
//       return SignInResponse(
//         success: false,
//         code: "SIGNIN_FAILED",
//         message: "Sign in failed with status ${response.statusCode}",
//       );
//     }
//   }

  

// }




class AuthService {
  final String baseUrl = "https://smart-habit-be.onrender.com"; // 🔑 replace with your API

  /// 🟢 Sign Up
  // Future<SignUpResponse> signUp(User user) async {
  //   final response = await http.post(
  //     Uri.parse("$baseUrl/auth/register"),
  //     headers: {"Content-Type": "application/json"},
  //     body: jsonEncode(user.toJson()),
  //   ).timeout(const Duration(seconds: 15));

  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     final result = SignUpResponse.fromJson(data);

  //     if (result.accessToken != null && result.refreshToken != null) {
  //       await TokenStorage.saveTokens(result.accessToken!, result.refreshToken!);
  //     }
  //     return result;
  //   } else {
  //     return SignUpResponse(
  //       success: false,
  //       code: "SIGNUP_FAILED",
  //       message: "Sign up failed with status ${response.statusCode}",
  //     );
  //   }
  // }

  // /// 🟢 Sign In
  // Future<SignInResponse> signIn(String email, String password) async {
  //   final response = await http.post(
  //     Uri.parse("$baseUrl/signin"),
  //     headers: {"Content-Type": "application/json"},
  //     body: jsonEncode({"email": email, "password": password}),
  //   ).timeout(const Duration(seconds: 15));

  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     final result = SignInResponse.fromJson(data);

  //     if (result.accessToken != null && result.refreshToken != null) {
  //       await TokenStorage.saveTokens(result.accessToken!, result.refreshToken!);
  //     }
  //     return result;
  //   } else {
  //     return SignInResponse(
  //       success: false,
  //       code: "SIGNIN_FAILED",
  //       message: "Sign in failed with status ${response.statusCode}",
  //     );
  //   }
  // }

  /// 🟡 Generic request with auto refresh
  // Future<http.Response> sendAuthorizedRequest(
  //   String endpoint, {
  //   String method = "GET",
  //   Map<String, String>? headers,
  //   dynamic body,
  // }) async {
  //   String? accessToken = await TokenStorage.getAccessToken();

  //   headers ??= {};
  //   headers["Content-Type"] = "application/json";
  //   if (accessToken != null) {
  //     headers["Authorization"] = "Bearer $accessToken";
  //   }

  //   Uri url = Uri.parse("$baseUrl/$endpoint");
  //   http.Response response;

  //   try {
  //     if (method == "POST") {
  //       response = await http
  //           .post(url, headers: headers, body: jsonEncode(body))
  //           .timeout(const Duration(seconds: 15));
  //     } else if (method == "PUT") {
  //       response = await http
  //           .put(url, headers: headers, body: jsonEncode(body))
  //           .timeout(const Duration(seconds: 15));
  //     } else if (method == "DELETE") {
  //       response = await http
  //           .delete(url, headers: headers)
  //           .timeout(const Duration(seconds: 15));
  //     } else {
  //       response =
  //           await http.get(url, headers: headers).timeout(const Duration(seconds: 15));
  //     }

  //     // If token expired -> try refresh
  //     if (response.statusCode == 401) {
  //       bool refreshed = await _refreshTokens();
  //       if (refreshed) {
  //         // Retry request after refresh
  //         return sendAuthorizedRequest(
  //           endpoint,
  //           method: method,
  //           headers: headers,
  //           body: body,
  //         );
  //       }
  //     }
  //     return response;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  /// 🔄 Refresh tokens
  // Future<bool> _refreshTokens() async {
  //   final refreshToken = await TokenStorage.getRefreshToken();
  //   if (refreshToken == null) return false;

  //   try {
  //     final response = await http.post(
  //       Uri.parse("$baseUrl/refresh"),
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode({"refreshToken": refreshToken}),
  //     ).timeout(const Duration(seconds: 15));

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       final newAccessToken = data["accessToken"];
  //       final newRefreshToken = data["refreshToken"];

  //       if (newAccessToken != null && newRefreshToken != null) {
  //         await TokenStorage.saveTokens(newAccessToken, newRefreshToken);
  //         return true;
  //       }
  //     }
  //     return false;
  //   } catch (e) {
  //     return false;
  //   }
  // }

  Future<SignInResponse> signIn(String email, String password) async {
  try {
    final response = await http
        .post(
          Uri.parse("$baseUrl/auth/login"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({"email": email, "password": password}),
        )
        .timeout(const Duration(seconds: 15));

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["success"] == true) {
      // ✅ Save token if available
      if (data["token"] != null) {
        await TokenStorage.saveToken(data["token"]);
      }
      return SignInResponse.fromJson(data);
    } else {
      return SignInResponse(
        success: false,
        code: data["code"] ?? "SIGNIN_FAILED",
        message: data["message"] ?? "Sign in failed",
      );
    }
  } on TimeoutException {
    return SignInResponse(
      success: false,
      code: "TIMEOUT",
      message: "Request timed out.",
    );
  } catch (e) {
    return SignInResponse(
      success: false,
      code: "ERROR",
      message: "Unexpected error: $e",
    );
  }
}

Future<SignUpResponse> signUp(User user) async {
  try {
    final response = await http
        .post(
          Uri.parse("$baseUrl/auth/register"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(user.toJson()),
        )
        .timeout(const Duration(seconds: 15));

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data["success"] == true) {
      // ✅ Save token if backend sends it at signup
      if (data["token"] != null) {
        await TokenStorage.saveToken(data["token"]);
      }
      return SignUpResponse.fromJson(data);
    } else {
      return SignUpResponse(
        success: false,
        code: data["code"] ?? "SIGNUP_FAILED",
        message: data["message"] ?? "Sign up failed",
      );
    }
  } on TimeoutException {
    return SignUpResponse(
      success: false,
      code: "TIMEOUT",
      message: "Request timed out.",
    );
  } catch (e) {
    return SignUpResponse(
      success: false,
      code: "ERROR",
      message: "Unexpected error: $e",
    );
  }
}


  // 🔹 SEND OTP
  // -------------------------------
  Future<Map<String, dynamic>> sendOtp(String email) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/send-otp"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email}),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return {"success": true, "message": "OTP sent to $email"};
      } else {
        return {
          "success": false,
          "message": "Failed to send OTP (status ${response.statusCode})"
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
      final response = await http.post(
        Uri.parse("$baseUrl/verify-otp"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "otp": otp}),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return {"success": true, "message": "OTP verified successfully"};
      } else {
        return {
          "success": false,
          "message": "Invalid or expired OTP (status ${response.statusCode})"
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
      String email, String newPassword) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/reset-password"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "newPassword": newPassword}),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return {"success": true, "message": "Password reset successful"};
      } else {
        return {
          "success": false,
          "message": "Failed to reset password (status ${response.statusCode})"
        };
      }
    } catch (e) {
      return {"success": false, "message": "Error: $e"};
    }
  }
}