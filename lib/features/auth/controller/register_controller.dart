


import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../data/repo/auth_repo.dart';
import '../view/screens/register/email_verification_screen.dart';

class RegisterController extends GetxController {

  DioClient dioClient;
  AuthRepo authRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  RegisterController({
    required this.authRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });

  var selectedRole = "user".obs;
  var email = "".obs;
  void toggleRole(String role) {
    selectedRole.value = role;
  }

  var isSignUpLoading = false.obs;
    var isPasswordHidden = true.obs;
    var isConfirmPasswordHidden = true.obs;

    void togglePasswordVisibility() {
      isPasswordHidden.value = !isPasswordHidden.value;
    }
    void toggleConfirmPasswordVisibility() {
      isConfirmPasswordHidden.value = !isConfirmPasswordHidden.value;
    }


  var isChecked = false.obs;
  void toggleCheckbox() {
    isChecked.value = !isChecked.value;
  }



  Future<bool> signUpInfo(
      String firstName,
      String lastName,
      String email,
      String password,
      String confirmPassword,
      String profileType,

      ) async {
    isSignUpLoading.value = true;

    try {
      final data = {
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "password": password,
        "password_confirmation": confirmPassword,
        "profile_type": profileType
      };

      Get.dialog(
        LoadingDialog(loadText: "Sign Up..."),
        barrierDismissible: false,
      );

      final apiResponse = await authRepo.signUpData(data);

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
        Get.toNamed(EmailVerificationScreen.routeName);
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
      isSignUpLoading.value = false;
    }
  }



}