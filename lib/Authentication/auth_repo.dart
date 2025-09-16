// import 'package:smart_habit_tracker/Authentication/auth_service.dart';
// import 'package:smart_habit_tracker/Authentication/user_model.dart';
// import 'package:smart_habit_tracker/Authentication/responses.dart';

// class UserRepository {
//   final AuthService _service;
//   UserRepository(this._service);

//   Future<SignUpResponse> signUp(User user) {
//     return _service.signUp(user);
//   }

//   Future<SignInResponse> signIn(String email, String password) {
//     return _service.signIn(email, password);
//   }

//   Future<Map<String, dynamic>> sendOtp(String email) {
//     return _service.sendOtp(email);
//   }

//   Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
//     return await _service.verifyOtp(email, otp);
//   }

//   Future<Map<String, dynamic>> resetPassword({
//     required String email,
//     required String newPassword,
//   }) {
//     return _service.resetPassword(email, newPassword);
//   }
// }



import 'package:smart_habit_tracker/Authentication/auth_service.dart';
import 'package:smart_habit_tracker/Authentication/responses.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';

class UserRepository {
  final AuthService _service;
  UserRepository(this._service);

  Future<SignUpResponse> signUp(User user) => _service.signUp(user);
  Future<SignInResponse> signIn(String email, String password) =>
      _service.signIn(email, password);

  // Example of protected request
  // Future<void> fetchProfile() async {
  //   final response = await _service.sendAuthorizedRequest("user/profile");
  //   print("Profile response: ${response.body}");
  // }

  // -------------------------------
  // 🔹 SEND OTP
  // -------------------------------
  Future<Map<String, dynamic>> sendOtp(String email) {
    return _service.sendOtp(email);
  }

  // -------------------------------
  // 🔹 VERIFY OTP
  // -------------------------------
  Future<Map<String, dynamic>> verifyOtp(String email, String otp) {
    return _service.verifyOtp(email, otp);
  }

  // -------------------------------
  // 🔹 RESET PASSWORD
  // -------------------------------
  Future<Map<String, dynamic>> resetPassword(String email, String newPassword) {
    return _service.resetPassword(email, newPassword);
  }
}