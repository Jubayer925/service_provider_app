import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/contractor/home/data/model/browse_service_model.dart';
import 'package:tapeit12/features/contractor/home/data/repo/contractor_home_repo.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../user/profile/controller/edit_profile_controller.dart';

class BrowseServiceController extends GetxController {

  final DioClient dioClient;
  final ContractorHomeRepo contractorHomeRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  BrowseServiceController({
    required this.dioClient,
    required this.contractorHomeRepo,
    required this.sharedPreferencesClass,
  });

  @override
  void onInit() {
    // TODO: implement onInit

    getBrowseOrdersInfo("", "");
    super.onInit();
  }

  var searchController = TextEditingController().obs;
  var selectedServiceId = "".obs;
  var isBrowseLoading = false.obs;

  var browseServiceModel = Rxn<BrowseServiceModel>();


  /// ================= get browse orders API =================
  Future<void> getBrowseOrdersInfo(String keyword, String serviceId) async {
    isBrowseLoading.value = true;
    try {
      ApiResponse apiResponse = await contractorHomeRepo.getBrowseServices(keyword, serviceId,'');
      debugPrint("===================== Get browse orders Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        browseServiceModel.value = BrowseServiceModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load browser data');
      debugPrint("❌ Error: $e");
    } finally {
      isBrowseLoading.value = false;
    }
  }

}