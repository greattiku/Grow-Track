import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_habit_tracker/Authentication/auth_repo.dart';
import 'package:smart_habit_tracker/Authentication/loading_screen.dart';
import 'package:smart_habit_tracker/Authentication/responses.dart';
import 'package:smart_habit_tracker/Authentication/token_storage.dart';
import 'package:smart_habit_tracker/Authentication/user_details.dart';
import 'package:smart_habit_tracker/Authentication/user_model.dart';
import 'package:smart_habit_tracker/Profile/profile_repo.dart';
import 'package:smart_habit_tracker/utils/helper_utility.dart';

import '../routes/pages_route.dart';

enum PasswordStrength { weak, medium, strong }

class AuthController extends GetxController {
  final UserRepository _userRepository;
  AuthController(this._userRepository);

  // Mode flag
  // var isSignUpMode = false;
    final box = Hive.box('userBox');
  // Loading state
  var isLoading = false.obs;
  var isChecked = false.obs;
  var isEmailValid = false.obs;

  var isOtpCorrect = false.obs;
  var validValue = '1234';
  var timeLeft = 60.obs;
  var isTimerRunning = false.obs;
  var otpError = false.obs;
  var otpErrorMessage = ''.obs;
  var feedback = ''.obs;

  // Text editing controllers
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final signinemailController = TextEditingController();
  final signinpasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  List<TextEditingController> otpControllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();

  // Validation observables
  var fullNameError = Rxn<String>();
  var emailError = Rxn<String>();
  var passwordError = Rxn<String>();
  var confirmPasswordError = Rxn<String>();
  var newPasswordError = Rxn<String>();
  var confirmNewPasswordError = Rxn<String>();

  var hasMinLength = false.obs;
  var hasUppercase = false.obs;
  var hasLowercase = false.obs;
  var hasNumber = false.obs;
  var hasSpecialChar = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Confirm password check
    confirmPasswordController.addListener(_checkPasswordMatch);
    isOtpCorrect.value = false;
    clearOtpFields();
    timeLeft.value = 60;
    confirmNewPasswordController.addListener(_checkNewPasswordMatch);
    _loadUserFromStorage();
  }
// load on startup (in onInit)
void _loadUserFromStorage() {
  final data = box.get('currentUser');
  if (data != null) {
    final map = Map<String, dynamic>.from(data);
    final user = UserDetails.fromMap(map);
    setUser(user);
  }
}

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    signinemailController.dispose();
    signinpasswordController.dispose();
    confirmPasswordController.dispose();
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
    for (var controllers in otpControllers) {
      controllers.dispose();
    }
    super.onClose();
  }

  void clearTextField() {
    fullNameController.clear();
    emailController.clear();
    passwordController.clear();
    signinemailController.clear();
    signinpasswordController.clear();
    confirmPasswordController.clear();
    newPasswordController.clear();
    confirmNewPasswordController.clear();
  }

  void clearOtpFields() {
    for (var controllers in otpControllers) {
      controllers.clear();
    }
  }

  void toggleIsChecked() {
    isChecked.value = !isChecked.value;
  }

  bool get allRequirementsMet =>
      hasMinLength.value &&
      hasUppercase.value &&
      hasLowercase.value &&
      hasNumber.value &&
      hasSpecialChar.value;
  // ----------------- VALIDATION -----------------

  // void validateFullName(String? value) {
  //   fullNameError.value = (value == null || value.isEmpty)
  //       ? 'Full name cannot be empty'
  //       : null;
  // }
void validateFullName(String? value) {
  if (value == null || value.trim().isEmpty) {
    fullNameError.value = 'Full name cannot be empty';
    return;
  }

  final trimmedValue = value.trim();

  // ✅ Check length limit (max 50)
  if (trimmedValue.length > 50) {
    fullNameError.value = 'Full name cannot exceed 50 characters';
    return;
  }

  // ✅ Allow only alphabets and limited special characters
  final nameRegExp = RegExp(r"^[A-Za-z\s\-\.'’]+$");

  if (!nameRegExp.hasMatch(trimmedValue)) {
    fullNameError.value =
        'Full name can only contain letters, spaces, hyphens, apostrophes, and periods';
    return;
  }

  // ✅ Reject if it has no letters (only symbols)
  final onlyLettersRegExp = RegExp(r"[A-Za-z]");
  if (!onlyLettersRegExp.hasMatch(trimmedValue)) {
    fullNameError.value = 'Full name must contain at least one letter';
    return;
  }

  // ✅ Passed all checks
  fullNameError.value = null;
}



  bool validateEmail(String? value) {
    if (value != null && GetUtils.isEmail(value)) {
      emailError.value = null;
      isEmailValid.value = true;
      return true;
    } else {
      emailError.value = 'Please enter a valid email address';
      isEmailValid.value = false;
      return false;
    }
  }

  // String? validatePassword(String? value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Please enter a password';
  //   }
  //   if (value.length < 8) {
  //     return 'Password must be at least 8 characters';
  //   }
  //   if (!RegExp(
  //     r'^(?=.[a-z])(?=.[A-Z])(?=.\d)(?=.[!@#\$%^&*()_+=\-{}\[\]|:;"<>,.?/~`]).+$',
  //   ).hasMatch(value)) {
  //     return 'Password must contain at least one \nuppercase letter,\none lowercase letter, \none number, \none character';
  //   }
  //   return null; // ✅ valid
  // }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a password";
    }

    // checklist updates
    hasMinLength.value = value.length >= 8;
    hasUppercase.value = value.contains(RegExp(r'[A-Z]'));
    hasLowercase.value = value.contains(RegExp(r'[a-z]'));
    hasNumber.value = value.contains(RegExp(r'[0-9]'));
    hasSpecialChar.value = value.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));

    // if one fails, return a generic error
    if (!hasMinLength.value ||
        !hasUppercase.value ||
        !hasLowercase.value ||
        !hasNumber.value ||
        !hasSpecialChar.value) {
      return "Password must meet all requirements";
    }

    return null; // ✅ valid password
  }

  _checkPasswordMatch() {
    if (passwordController.text.isNotEmpty &&
        confirmPasswordController.text.isNotEmpty) {
      if (passwordController.text != confirmPasswordController.text) {
        confirmPasswordError.value = 'Passwords do not match';
      } else {
        confirmPasswordError.value = null;
      }
    }
  }

  // ----------------- FORM VALIDATION -----------------

  bool _validateSignUp() {
    validateFullName(fullNameController.text);
    validateEmail(emailController.text);
    passwordError.value = validatePassword(passwordController.text);
    _checkPasswordMatch();

    if (!isChecked.value) {
      Get.snackbar('Error', 'Please agree to the terms and conditions');
      return false;
    }

    return fullNameError.value == null &&
        emailError.value == null &&
        passwordError.value == null &&
        confirmPasswordError.value == null;
  }

  bool _validateSignIn() {
    validateEmail(emailController.text);
    passwordError.value = passwordController.text.isEmpty
        ? 'Password cannot be empty'
        : null;

    return emailError.value == null && passwordError.value == null;
  }

  // ----------------- SIGN UP -----------------

  Future<void> signUp() async {
    // ✅ validate password & confirm password first

    if (!_validateSignUp() ||
        passwordError.value != null ||
        confirmPasswordError.value != null) {
      return; // stop signup if errors exist
    }

    isLoading.value = true;
    Get.to(() => LoadingScreen(text: 'Signing up...'));

    try {
      final user = User(
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      SignUpResponse response = await _userRepository.signUp(user);

      if (response.success) {
        final profileRepo = Get.find<ProfileRepository>();
        profileRepo.setLoggedIn(true);
        profileRepo.setOnboarded(false);

        Get.snackbar("Success", response.message ?? "Sign up successful!");
        Get.offAllNamed(Routes.signIn);
        clearTextField();
      } else {
        Get.back();
        switch (response.code) {
          case "SIGNUP_FAILED":
            showAppSnackBar(
              title: "Error",
              message: "Sign up failed. Please try again.",
            );

            break;
          case "EMAIL_ALREADY_EXISTS":
            showAppSnackBar(title: "Error", message: "Email already exists.");
            break;
          default:
            Get.snackbar(
              "Error",
              response.message ?? "Unknown error occurred.",
            );
          // showAppSnackBar(
          //   title: "Error",
          //   message: response.message ?? "Unknown error occurred.",
          //   bgColor: Colors.red,
          // );
        }
        //  Get.back();
      }
    } catch (e) {
      Get.back();
      Get.snackbar("Error", "Something went wrong: please try again");
    } finally {
      isLoading.value = false;
    }
  }

  // ----------------- SIGN IN -----------------

  // Future<void> signIn() async {
  //   if (!_validateSignIn()) return;

  //   isLoading.value = true;
  //   Get.to(() => LoadingScreen(text: 'Signing in...'));
  //   try {
  //     SignInResponse response = await _userRepository.signIn(
  //       emailController.text,
  //       passwordController.text,
  //     );

  //     if (response.success) {
  //       final profileRepo = Get.find<ProfileRepository>();
  //       profileRepo.setLoggedIn(true);
  //       if (profileRepo.hasOnboarded) {
  //         Get.offAllNamed(Routes.pages);
  //       } else {
  //         Get.offAllNamed(Routes.habitPreselection);
  //       }
  //       // ✅ Now fetch user details using the token just saved
  //       await fetchUserDetails();

  //       Get.snackbar("Success", response.message ?? "Sign in successful!");
  //       // Get.offAllNamed(Routes.habitPreselection);
  //       clearTextField();
  //     } else {
  //       Get.back();
  //       switch (response.code) {
  //         case "EMAIL_NOT_FOUND":
  //           Get.snackbar("Error", "Email not found.");
  //           break;
  //         case "SIGNIN_FAILED":
  //           Get.snackbar("Error", "Signin failed plese try again.");
  //           break;
  //         case "INVALID_CREDENTIALS":
  //           Get.snackbar("Error", "Invalid email or password.");
  //           break;
  //         default:
  //           Get.snackbar(
  //             "Error",
  //             response.message ?? "Unknown error occurred.",
  //           );
  //         // Get.back();
  //       }
  //     }
  //   } catch (e) {
  //     Get.back();
  //     Get.snackbar("Error", "Something went wrong: $e");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> signIn() async {
  if (!_validateSignIn()) return;

  isLoading.value = true;
  Get.to(() => LoadingScreen(text: 'Signing in...'));
  try {
    SignInResponse response = await _userRepository.signIn(
      emailController.text,
      passwordController.text,
    );

    if (response.success) {
      final profileRepo = Get.find<ProfileRepository>();

      // ✅ Save token securely
      if (response.token != null) {
        await TokenStorage.saveToken(response.token!);
      }

      profileRepo.setLoggedIn(true);

      // ✅ Route based on onboarding state
      if (profileRepo.hasOnboarded) {
        Get.offAllNamed(Routes.pages);
      } else {
        Get.offAllNamed(Routes.habitPreselection);
      }

      // ✅ Fetch user details with the new token
      await fetchUserDetails();

      Get.snackbar("Success", response.message ?? "Sign in successful!");
      clearTextField();
    } else {
      Get.back();
      switch (response.code) {
        case "EMAIL_NOT_FOUND":
          Get.snackbar("Error", "Email not found.");
          break;
        case "SIGNIN_FAILED":
          Get.snackbar("Error", "Signin failed please try again.");
          break;
        case "INVALID_CREDENTIALS":
          Get.snackbar("Error", "Invalid email or password.");
          break;
        default:
          Get.snackbar(
            "Error",
            response.message ?? "Unknown error occurred.",
          );
      }
    }
  } catch (e) {
    Get.back();
    Get.snackbar("Error", "Something went wrong: $e");
  } finally {
    isLoading.value = false;
  }
}


  // ----------------- OTP VALIDATION -----------------


  // bool validateOtp() {
  //   otpError.value = false;
  //   isOtpCorrect.value = false;
  //   String otpValue = '';
  //   for (var sum in otpControllers) {
  //     otpValue += sum.text;
  //   }

  //   if (otpValue.isEmpty || otpValue.length != otpControllers.length) {
  //     Get.snackbar('Failed', 'Please enter a valid value');
  //     return false;
  //   } else if (otpValue == validValue) {
  //     otpError.value = false;
  //     isOtpCorrect.value = true;
  //     //  signUp('', '');
  //     return true;
  //   } else {
  //     otpError.value = true;
  //     isOtpCorrect.value = false;
  //     //Get.snackbar('failed', 'Invalid OTP');
  //     clearOtpFields();
  //     return false;
  //   }
  // }

  Future<void> sendOtp() async {
    if (emailController.text.trim().isEmpty) {
      Get.snackbar("Error", "Email is required.");
      return;
    }

    isLoading.value = true;
    Get.to(() => LoadingScreen(text: 'sending otp'));
    try {
      final response = await _userRepository.sendOtp(
        emailController.text.trim(),
      );

      if (response['success'] == true) {
        Get.snackbar(
          "Success",
          response['message'] ?? "OTP sent, please check your inbox!",
        );
        Get.toNamed(Routes.otp);
        countDown();
      } else {
        Get.back();
        switch (response['code']) {
          case "EMAIL_NOT_FOUND":
            Get.snackbar("Error", "Email not found.");
            break;
          case "OTP_FAILED":
            Get.snackbar("Error", "Failed to send OTP. Please try again.");
            break;
          default:
            Get.snackbar(
              "Error",
              response['message'] ?? "Unknown error occurred.",
            );
        }
      }
    } catch (e) {
      Get.back();
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void countDown() {
    isTimerRunning.value = true;
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (timeLeft.value > 0) {
        timeLeft.value--;
        print('timer is ${timeLeft.value}');
      } else {
        timer.cancel();
        isTimerRunning.value = false;
      }
    });
  }

  void resetTimer() {
    if (!isTimerRunning.value) {
      timeLeft.value = 60;
      //  sendOTP();
      countDown();
    }
  }

  Future<void> verifyOtp() async {
    String otpValue = '';
    for (var controller in otpControllers) {
      otpValue += controller.text;
    }

    if (otpValue.isEmpty || otpValue.length != otpControllers.length) {
      otpError.value = true;
      isOtpCorrect.value = false;
      otpErrorMessage.value = "Please enter a valid OTP.";
      return;
    }

    isLoading.value = true;
    try {
      final response = await _userRepository.verifyOtp(
        emailController.text.trim(),
        otpValue,
      );

      if (response['success'] == true) {
        otpError.value = false;
        isOtpCorrect.value = true;
        otpErrorMessage.value = '';
        Get.snackbar(
          "Success",
          response['message'] ?? "OTP verified successfully!",
        );
        Get.toNamed(Routes.secureAccount);
      } else {
        otpError.value = true;
        isOtpCorrect.value = false;
        otpErrorMessage.value = response['message'] ?? "Invalid OTP.";
        clearOtpFields();
        Get.snackbar("Error", otpErrorMessage.value);
      }
    } catch (e) {
      otpError.value = true;
      otpErrorMessage.value = "Request failed: $e";
      Get.snackbar("Error", "Request Failed");
    } finally {
      isLoading.value = false;
    }
  }
  // ----------------- NEWPASSWORD VALIDATION -----------------

  // --- New Password Validation ---
  void _checkNewPasswordMatch() {
    if (newPasswordController.text.isNotEmpty &&
        confirmNewPasswordController.text.isNotEmpty) {
      if (newPasswordController.text != confirmNewPasswordController.text) {
        confirmNewPasswordError.value = 'Passwords do not match';
      } else {
        confirmNewPasswordError.value = null;
      }
    }
  }

  void validateNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      newPasswordError.value = 'New Password cannot be empty';
    } else if (value.length < 8) {
      // ✅ FIXED: less than 8, not greater
      newPasswordError.value = 'Password must be at least 8 characters';
    } else {
      newPasswordError.value = null;
    }
  }

  void validateConfirmNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      confirmNewPasswordError.value = 'Confirm Password cannot be empty';
    } else {
      confirmNewPasswordError.value = null;
    }
    _checkNewPasswordMatch();
  }

  bool _validateSecureAccount() {
    validateNewPassword(newPasswordController.text);
    validateConfirmNewPassword(confirmNewPasswordController.text);

    return newPasswordError.value == null &&
        confirmNewPasswordError.value == null;
  }

  Future<void> saveNewPassword() async {
    if (!_validateSecureAccount()) return;

    isLoading.value = true;
    try {
      final response = await _userRepository.resetPassword(
        emailController.text.trim(),
        newPasswordController.text.trim(),
      );

      if (response['success'] == true) {
        Get.snackbar('Success', response['message'] ?? 'Password updated!');
        Get.offAllNamed(Routes.resetSuccess);
        clearTextField();
      } else {
        switch (response['code']) {
          case "INVALID_OTP":
            Get.snackbar("Error", "Incorrect OTP.");
            break;
          case "RESET_FAILED":
            Get.snackbar(
              "Error",
              "Failed to update password. Please try again.",
            );
            break;
          default:
            Get.snackbar(
              "Error",
              response['message'] ?? "Unknown error occurred.",
            );
        }
      }
    } catch (e) {
      Get.snackbar("Error", "Request Failed $e");
    } finally {
      isLoading.value = false;
    }
  }

  void setUser(UserDetails user) {
    userDetails.value = user;

    // ✅ sync text controllers so UI reflects latest data
    fullNameController.text = user.fullName;
    emailController.text = user.email;
    passwordController.clear(); // optional, don’t pre-fill password
  }

  var userDetails = Rx<UserDetails?>(null);
  // var isLoading = false.obs;

  Future<void> fetchUserDetails() async {
    print('im entering details controller');
    isLoading.value = true;
    final response = await _userRepository.getUserDetails();

    if (response.success && response.user != null) {
      //   userDetails.value = response.user;
      //   fullNameController.text = response.user!.fullName;
      //   print('${fullNameController.text} is fullname');
      // emailController.text = response.user!.email;
      setUser(response.user!);
  
      box.put('currentUser', response.user!.toMap());
    } else {
      Get.snackbar("Error", response.message ?? "Could not load profile");
    }

    isLoading.value = false;
  }

  var userDetail = Rxn<User>();
  Future<void> updateProfile() async {
  // --- Validate inputs ---
  validateFullName(fullNameController.text);
  bool isEmailOk = validateEmail(emailController.text);

  // Password validation (only if user typed something)
  if (passwordController.text.trim().isNotEmpty) {
    passwordError.value = validatePassword(passwordController.text);
  } else {
    passwordError.value = null; // ignore empty password → don’t force change
  }

  // Check if any error exists
  if (fullNameError.value != null ||
      !isEmailOk ||
      passwordError.value != null) {
    Get.snackbar("Validation Error", "Please fix the errors before updating.");
    return;
  }

  try {
    isLoading.value = true;
    Get.to(() => LoadingScreen(text: 'Updating account...'));

    final token = await TokenStorage.getToken();
    if (token == null) {
      isLoading.value = false;
      Get.snackbar("Session Expired", "Please log in again.");
      Get.offAllNamed(Routes.signIn);
      return;
    }

    final updatedUser = await _userRepository.updateProfile(
      token,
      User(
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim().isEmpty
            ? null
            : passwordController.text.trim(),
      ),
    );

    if (updatedUser != null) {
      userDetails.value = updatedUser.toUserDetails(); // ✅ refresh state
      Get.back(); // close loading screen
      Get.snackbar("Success", "Profile updated successfully!");
    } else {
      Get.back();
    }
  } catch (e) {
    Get.back();
    Get.snackbar("Error", "Something went wrong: $e");
  } finally {
    isLoading.value = false;
  }
}


  void logout() {
    _userRepository.profileRepo.logout();
// ✅ Remove persisted user
  Hive.box('userBox').delete('currentUser');
    Get.offAllNamed(Routes.signIn); // or Routes.login, depending on your flow
  }

}
