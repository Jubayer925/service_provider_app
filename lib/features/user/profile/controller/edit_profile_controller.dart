import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tapeit12/features/user/profile/data/model/profile_model.dart';
import 'package:tapeit12/features/user/profile/data/repo/profile_repo.dart';

import '../../../../common/widgets/loading_dialogue.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../auth/view/screens/login_forgot/login_screen.dart';

class EditProfileController extends GetxController {

  final DioClient dioClient;
  final ProfileRepo profileRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  EditProfileController({
    required this.dioClient,
    required this.profileRepo,
    required this.sharedPreferencesClass,
  });


  @override
  void onInit() {
    // TODO: implement onInit
    getProfile();
    super.onInit();
  }


  var isSwitchLoading = false.obs;
  var isEditProfileLoading = false.obs;
  var isGetProfileLoading = true.obs;
  final ImagePicker _picker = ImagePicker();

  var selectedImage = Rxn<XFile>();
  Future<void> pickImage(ImageSource source, {required bool isFront}) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = pickedFile;

    }
  }

  var profileModel = Rxn<ProfileModel>();


  /// ================= get profile API =================
  Future<void> getProfile() async {
    isGetProfileLoading.value = true;
    try {
      ApiResponse apiResponse = await profileRepo.getProfileData();
      debugPrint("===================== Get Profile Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        profileModel.value = ProfileModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile data');
      debugPrint("❌ Error: $e");
    } finally {
      isGetProfileLoading.value = false;
    }
  }


  /// edit profile api ======================
  Future<bool> editProfileInfo({
    required String firstName,
    required String lastName,
    required String email,
    XFile? image,
  }) async {
    isEditProfileLoading.value = true;

    try {
      // Show loading dialog
      Get.dialog(
        LoadingDialog(loadText: "Updating Profile..."),
        barrierDismissible: false,
      );

      // Call API
      final apiResponse = await profileRepo.editProfile(
        firstName: firstName,
        lastName: lastName,
        email: email,
        image: image,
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


        final errorMessage = responseData["message"] ?? "Profile update failed";
        Get.snackbar('Error', errorMessage,);
        return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Profile update Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isEditProfileLoading.value = false;
    }
  }


  /// switch profile api
  Future<bool> switchProfileInfo(
      String type,
      ) async {
    try {
      final data = {
        "profile_type": type,
      };
      isSwitchLoading.value = true;

      final apiResponse = await profileRepo.switchProfile(data);

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }
      isSwitchLoading.value = false;

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed');
        return false;
      }

      if (apiResponse.response!.statusCode == 200 ) {

        await dioClient.updateHeader();
        return true;
      }

      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Switch profile Error: $e\n$stackTrace");
      }
      return false;
    }
  }




}


/// ================= TOKEN HANDLER =================
void handleTokenExpiration(ApiResponse apiResponse) {
  final response = apiResponse.response;

  if (response?.statusCode == 401 &&
      response?.data != null &&
      response?.data['message'] == "Token is Expired") {

    // Optional: clear stored token
    // await storage.remove('token');

    Get.offAllNamed(LoginScreen.routeName);
  }
}
