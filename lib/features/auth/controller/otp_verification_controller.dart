import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../data/repo/auth_repo.dart';
import '../view/screens/login_forgot/forgot_otp_screen.dart';
import '../view/screens/login_forgot/new_pass_screen.dart';

class OtpVerificationController extends GetxController {

  DioClient dioClient;
  AuthRepo authRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  OtpVerificationController({
    required this.authRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });

  var start = 30.obs;
  var canResend = false.obs;
  var isLoading = false.obs;
  var otpCode = ''.obs;
  var email = "".obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    canResend.value = false;
    start.value = 30;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (start.value == 0) {
        canResend.value = true;
        timer.cancel();
      } else {
        start.value--;
      }
    });
  }

  void resendCode() async {
    if (canResend.value) {
      forgotPassInfo(email.value.toString());

      startTimer();
    }
  }

  void updateOtp(String code) {
    otpCode.value = code;
  }


/// forgot password
  Future<bool> forgotPassInfo(
      String email,

      ) async {

    try {
      final data = {
        "email": email,
      };

      Get.dialog(
        LoadingDialog(loadText: "Forgot Password..."),
        barrierDismissible: false,
      );

      final apiResponse = await authRepo.forgotPass(data);

      if (Get.isDialogOpen == true) Get.back();
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 ) {

        await dioClient.updateHeader();
        Get.toNamed(OtpVerificationScreen.routeName);
        return true;
      }

      final errorMessage = responseData["message"] ?? "Forgot pass failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Forgot pass Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }



  /// verify otp
  Future<bool> forgotOtpVerifyInfo(
      String email,
      String otp,

      ) async {

    try {
      final data = {
        "email": email,
        'otp': otp
      };

      Get.dialog(
        LoadingDialog(loadText: "Verifying Otp..."),
        barrierDismissible: false,
      );

      final apiResponse = await authRepo.forgotOtpVerify(data);

      if (Get.isDialogOpen == true) Get.back();
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 ) {

        await dioClient.updateHeader();
        Get.toNamed(NewPasswordScreen.routeName);
        return true;
      }

      final errorMessage = responseData["message"] ?? "Forgot pass otp failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Forgot pass otp Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }




/// reset password
  Future<bool> resetPassInfo(
      String email,
      String password,
      String confirmPassword,

      ) async {

    try {
      final data = {
        "email": email,
        'password': password,
        'password_confirmation': confirmPassword
      };

      Get.dialog(
        LoadingDialog(loadText: "Password Reset..."),
        barrierDismissible: false,
      );

      final apiResponse = await authRepo.resetPass(data);

      if (Get.isDialogOpen == true) Get.back();
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 ) {

        await dioClient.updateHeader();
        return true;
      }

      final errorMessage = responseData["message"] ?? "Reset pass failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Reset pass Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    }
  }












  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
