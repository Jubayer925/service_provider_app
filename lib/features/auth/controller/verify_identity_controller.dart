import 'package:flutter/foundation.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';

import '../../../common/widgets/loading_dialogue.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../data/repo/auth_repo.dart';

class VerifyIdentityController extends GetxController {

  DioClient dioClient;
  AuthRepo authRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  VerifyIdentityController({
    required this.authRepo,
    required this.dioClient,
    required this.sharedPreferencesClass,
  });

  final ImagePicker _picker = ImagePicker();

  var isKycUploadLoading = false.obs;
  var selectedFrontImage = Rxn<XFile>();
  var selectedBackImage = Rxn<XFile>();

  Future<void> pickImage(ImageSource source, {required bool isFront}) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      if (isFront) {
        selectedFrontImage.value = pickedFile;
      } else {
        selectedBackImage.value = pickedFile;
      }
    }
  }


  /// upload kyc api ======================
  Future<bool> uploadKycInfo({
    XFile? front,
    XFile? back,
  }) async {
    isKycUploadLoading.value = true;

    try {
      // Show loading dialog
      Get.dialog(
        LoadingDialog(loadText: "Uploading Document..."),
        barrierDismissible: false,
      );

      // Call API
      final apiResponse = await authRepo.uploadKyc(
        front: front,
        back: back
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


      final errorMessage = responseData["message"] ?? "Kyc update failed";
      Get.snackbar('Error', errorMessage,);
      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Kyc update Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isKycUploadLoading.value = false;
    }
  }

}
