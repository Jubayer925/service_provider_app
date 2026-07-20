


import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/user/my_orders/data/model/id_wise_profile_details_model.dart';
import 'package:tapeit12/features/user/my_orders/data/model/others_profile_model.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../profile/controller/edit_profile_controller.dart';
import '../data/repo/my_orders_repo.dart';

class OthersProfileController extends GetxController {

  final DioClient dioClient;
  final UserOrderRepo orderRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  OthersProfileController({
    required this.dioClient,
    required this.orderRepo,
    required this.sharedPreferencesClass,
  });

  var isLoading = false.obs;
  var isIdWiseLoading = false.obs;
  var othersProfileModel = Rxn<OthersProfileModel>();
  var idWiseProfileModel = Rxn<IdWiseProfileDetailsModel>();



  /// ================= get bidder profile API =================
  Future<void> getOthersProfile(String id) async {
    isLoading.value = true;
    try {
      ApiResponse apiResponse = await orderRepo.showOthersProfileData(id);
      debugPrint("===================== Get profile response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        othersProfileModel.value = OthersProfileModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile data');
      debugPrint("❌ Error: $e");
    } finally {
      isLoading.value = false;
    }
  }


  /// ================= show id wise profile details API =================
  Future<void> getIdWiseProfileDetails(String id) async {
    isIdWiseLoading.value = true;
    try {
      ApiResponse apiResponse = await orderRepo.showIdWiseProfileDetails(id);
      debugPrint("===================== Get profile response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        idWiseProfileModel.value = IdWiseProfileDetailsModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile data');
      debugPrint("❌ Error: $e");
    } finally {
      isIdWiseLoading.value = false;
    }
  }

}