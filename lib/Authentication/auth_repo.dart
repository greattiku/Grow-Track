import 'package:smart_habit_tracker/Authentication/auth_service.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';
import 'package:smart_habit_tracker/Authentication/signin_response.dart';

class UserRepository {
  final AuthService _service;
  UserRepository(this._service);

  Future<SignUpResponse> signUp(User user) {
    return _service.signUp(user);
  }

  Future<SignInResponse> signIn(String email, String password) {
    return _service.signIn(email, password);
  }

  Future<Map<String, dynamic>> sendOtp(String email) {
    return _service.sendOtp(email);
  }

  Future<Map<String, dynamic>> verifyOtp(String email, String otp) async {
    return await _service.verifyOtp(email, otp);
  }

  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String newPassword,
  }) {
    return _service.resetPassword(email, newPassword);
  }
}
