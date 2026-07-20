

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/user/change_password/data/repo/password_repo.dart';

import '../../../../common/widgets/loading_dialogue.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';

class UserChangePassController extends GetxController {
  final DioClient dioClient;
  final PasswordRepo passwordRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  UserChangePassController({
    required this.dioClient,
    required this.passwordRepo,
    required this.sharedPreferencesClass,
  });

  var isCurrentHidden = true.obs;
  var isNewHidden = true.obs;
  var isConfirmHidden = true.obs;
  var isPassChangeLoading = false.obs;

  void toggleCurrentVisibility() {
    isCurrentHidden.value = !isCurrentHidden.value;
  }

  void toggleNewVisibility() {
    isNewHidden.value = !isNewHidden.value;
  }

 void toggleConfirmVisibility() {
    isConfirmHidden.value = !isConfirmHidden.value;
  }


  /// change pass info ======================
  Future<bool> changePassInfo({
    required String oldPass,
    required String newPass,
    required String confirmPass,
  }) async {
    isPassChangeLoading.value = true;

    try {
      // Show loading dialog
      Get.dialog(
        LoadingDialog(loadText: "Password Changing..."),
        barrierDismissible: false,
      );

      // Call API
      final apiResponse = await passwordRepo.changePassword(
        oldPass: oldPass,
        newPass: newPass,
        passConfirm: confirmPass
      );

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed',);
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 ) {
        await dioClient.updateHeader();
        return true;
      }


      final errorMessage = responseData["message"] ?? "password update failed";
      Get.snackbar('Error', errorMessage,);
      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("password update Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isPassChangeLoading.value = false;
    }
  }


}