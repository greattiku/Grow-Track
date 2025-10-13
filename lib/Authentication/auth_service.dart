import 'dart:async';
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:smart_habit_tracker/Authentication/token_storage.dart';
import 'package:smart_habit_tracker/Authentication/user_details.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';
import 'package:smart_habit_tracker/Authentication/responses.dart';


class AuthService {
  final String baseUrl = 
  //"https://be.smarthabit.kode.camp";
  "https://be.smarthabit.kode.camp";
      //"https://smart-habit-be.onrender.com"; // 🔑 replace with your API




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
    return SignUpResponse.failure("Unexpected error: ", code: "ERROR");
  }
}

 /// 🔵 Sign In
//   Future<SignInResponse> signIn(String email, String password) async {
//     try {
//       print("🔑 Sending login request to $baseUrl/auth/login");
// print("📩 Payload: {email: $email, password: $password}");
// print("🔑 baseUrl = $baseUrl");

//       final response = await http
//           .post(
//             Uri.parse("$baseUrl/auth/login"),
//             headers: {"Content-Type": "application/json"},
//             body: jsonEncode({"email": email, "password": password}),
//           )
//           .timeout(const Duration(seconds: 15));
          

//       final data = jsonDecode(response.body);

//       if (response.statusCode == 200) {
// print('response status ${response.statusCode}');
//         // ✅ Save JWT Token locally
//         if (data["token"] != null) {
//             print("🎉 Signup success: $data");
//           await TokenStorage.saveToken(data["token"]);
//           print('datatoken ${data['token']}');
//         }

//         return SignInResponse.fromJson(data);
//       } else {
//         return SignInResponse(
//           success: false,
//           code: "SIGNIN_FAILED",
//           message: data["message"] ?? "Sign in failed",
//         );
//       }
//     } on TimeoutException {
//       return SignInResponse(
//         success: false,
//         code: "TIMEOUT",
//         message: "Request timed out",
//       );
//     } catch (e) {
//       return SignInResponse(
//         success: false,
//         code: "ERROR",
//         message: "Unexpected error: $e",
//       );
//     }
//   }


Future<SignInResponse> signIn(String email, String password) async {
  try {
    print("🔑 Sending login request to $baseUrl/auth/login");
    print("📩 Payload: {email: $email, password: $password}");
    final response = await http
        .post(
          Uri.parse("$baseUrl/auth/login"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({"email": email, "password": password}),
        )
        .timeout(const Duration(seconds: 15));

    print("HTTP status: ${response.statusCode}");
    print("RAW response body: ${response.body}");
    final data = jsonDecode(response.body);
    print("Decoded JSON: $data");

    if (response.statusCode == 200) {
      if (data["access_token"] != null && (data["access_token"] as String).isNotEmpty) {
        print("🎉 Token received: ${data['access_token']}");
        await TokenStorage.saveToken(data["access_token"]);
        final check = await TokenStorage.getToken();
  print("📦 Token just saved (check)===========: $check");
      } else {
        print("⚠️ No token field in response or it's null/empty");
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



  Future<UserDetailsResponse> getUserDetails() async {
    print('i entered user details=====');
    try {
      final token = await TokenStorage.getToken();
      print("📦 Using token: $token");

      if (token == null) {
        return UserDetailsResponse.error("Please login again.");
      }

      final response = await http.get(
        Uri.parse("$baseUrl/auth/me"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("✅ /auth/me response for user details: ${response.statusCode} ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('data is==== $data');
        final user = UserDetails.fromJson(data);
        print('user is===$user');
        return UserDetailsResponse.success(user);
      } else {
        final data = jsonDecode(response.body);
        return UserDetailsResponse.error(data["message"] ?? "Failed to fetch user details");
      }
    } catch (e) {
      print("❌ Error fetching user details: $e");
      return UserDetailsResponse.error("Something went wrong");
    }
  }




Future<User?> updateProfile({
  required String token,
  required User user,
}) async {
  final url = Uri.parse("$baseUrl/auth/me");

  try {
    final response = await http.put(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(user.toJson()),
    );

    print("🔄 PUT /auth/me => ${response.statusCode} ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return User.fromJson(data);
    } else if (response.statusCode == 422) {
      // Parse Pydantic validation error
      final data = jsonDecode(response.body);
      final detail = data["detail"] as List?;
      final msg = detail != null && detail.isNotEmpty
          ? detail.first["msg"]
          : "Validation error";
      Get.snackbar("Validation Failed", msg);
      return null;
    } else {
      Get.snackbar(
        "Error",
        "Failed to update profile: ${response.body}",
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }
  } catch (e) {
    Get.snackbar("Error", "Something went wrong: $e");
    return null;
  }
}


  // 🔹 SEND OTP
  // -------------------------------
  Future<Map<String, dynamic>> sendOtp(String email) async {
    try {
      final response = await http
          .post(
            Uri.parse("$baseUrl/auth/forgot-password"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"email": email}),
          ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        print('${response.statusCode}');
        print("OTP sent to $email");
        return {"success": true, "message": "OTP sent to $email"};
        
      } else {
        print('otp failed ${response.statusCode}');
        return {
          "success": false,
          "message": "Failed to send OTP (status ${response.statusCode})",
        };
      }
    } catch (e) {
      print('error $e');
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
