import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/contractor/home/data/model/featured_order_model.dart';
import 'package:tapeit12/features/contractor/home/data/model/suggested_order_model.dart';
import 'package:tapeit12/features/contractor/home/data/repo/contractor_home_repo.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../user/profile/controller/edit_profile_controller.dart';

class ContractorHomeController extends GetxController {

  final DioClient dioClient;
  final ContractorHomeRepo contractorHomeRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  ContractorHomeController({
    required this.dioClient,
    required this.contractorHomeRepo,
    required this.sharedPreferencesClass,
  });

  @override
  void onInit() {
    // TODO: implement onInit

    getSuggestedOrderInfo();
    getFeaturedOrderInfo();
    super.onInit();
  }

  var isSuggestLoading = false.obs;
  var isFeaturedLoading = false.obs;

  var suggestedOrderModel = Rxn<SuggestedOrdersModel>();
  var featuredOrderModel = Rxn<PromotedOrdersModel>();


  /// ================= get suggested orders API =================
  Future<void> getSuggestedOrderInfo() async {
    isSuggestLoading.value = true;
    try {
      ApiResponse apiResponse = await contractorHomeRepo.getSuggestedOrder();
      debugPrint("===================== Get suggested orders Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        suggestedOrderModel.value = SuggestedOrdersModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load suggested data');
      debugPrint("❌ Error: $e");
    } finally {
      isSuggestLoading.value = false;
    }
  }

  /// ================= get featured orders API =================
  Future<void> getFeaturedOrderInfo() async {
    isFeaturedLoading.value = true;
    try {
      ApiResponse apiResponse = await contractorHomeRepo.getFeaturedOrders();
      debugPrint("===================== Get featured orders Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        featuredOrderModel.value = PromotedOrdersModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load promoted data');
      debugPrint("❌ Error: $e");
    } finally {
      isFeaturedLoading.value = false;
    }
  }




}