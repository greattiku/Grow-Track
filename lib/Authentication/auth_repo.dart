


import 'package:smart_habit_tracker/Authentication/auth_service.dart';
import 'package:smart_habit_tracker/Authentication/responses.dart';
import 'package:smart_habit_tracker/Authentication/user_details.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';
import 'package:smart_habit_tracker/Profile/profile_repo.dart';

class UserRepository {
  final AuthService _service;
  final ProfileRepository profileRepo;
  UserRepository(this._service,this.profileRepo);

  Future<SignUpResponse> signUp(User user) => _service.signUp(user);
  Future<SignInResponse> signIn(String email, String password) =>
      _service.signIn(email, password);
  // Future<UserDetailsResponse> getUserDetails() => _service.getUserDetails();
 /// Get user details
   Future<UserDetailsResponse> getUserDetails() {
    return _service.getUserDetails();
  }

   Future<User?> updateProfile(String token, User user) {
    return _service.updateProfile(token: token, user: user);
  }



  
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