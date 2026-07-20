import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../data/repo/auth_repo.dart';

class EmailVerificationController extends GetxController {

  DioClient dioClient;
  AuthRepo authRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  EmailVerificationController({
    required this.authRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });


  var isSignUpOtpLoading = false.obs;
  var start = 50.obs;
  var canResend = false.obs;
  var isLoading = false.obs;
  var otpCode = ''.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  void startTimer() {
    canResend.value = false;
    start.value = 50;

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
      isLoading.value = true;

      // Simulate resend process
      await Future.delayed(const Duration(seconds: 10));

      isLoading.value = false;
      startTimer();
    }
  }

  void updateOtp(String code) {
    otpCode.value = code;
  }


  Future<bool> emailVerifyInfo(
      String email,
      String otp,

      ) async {
    isSignUpOtpLoading.value = true;

    try {
      final data = {
        "email": email,
        "otp": otp
      };

      Get.dialog(
        LoadingDialog(loadText: "Otp Verification..."),
        barrierDismissible: false,
      );

      final apiResponse = await authRepo.signUpOtpVerify(data);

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
        final token = responseData["token"].toString();
        await SharedPreferencesClass.setValue(AppConstants.isLogIn, "true");
        await SharedPreferencesClass.setValue(AppConstants.token, token);
        await dioClient.updateHeader();

        return true;
      }

      final errorMessage = responseData["message"] ?? "Login failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Login Error: $e\n$stackTrace");
      }
      Get.snackbar('Error', 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isSignUpOtpLoading.value = false;
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
