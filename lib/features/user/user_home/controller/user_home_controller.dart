import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tapeit12/features/user/user_home/data/model/category_model.dart';
import 'package:tapeit12/features/user/user_home/data/model/service_model.dart';
import 'package:tapeit12/features/user/user_home/data/repo/home_repo.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../profile/controller/edit_profile_controller.dart';

class UserHomeController extends GetxController {

  final DioClient dioClient;
  final UserHomeRepo userHomeRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  UserHomeController({
    required this.dioClient,
    required this.userHomeRepo,
    required this.sharedPreferencesClass,
  });

@override
  void onInit() {
    // TODO: implement onInit
  getUserHomeCategories();
    super.onInit();
  }

  var serviceName = "".obs;
  var totalSpecialist = "".obs;
  var selectedServiceId = "".obs;


  var isCatLoading = false.obs;
  var isPlaceOrderLoading = false.obs;
  var isServiceLoading = false.obs;
  var selectedCat = "Cleaning".obs;

  var homeCategoriesModel = Rxn<CategoryModel>();
  var serviceModel = Rxn<ServiceModel>();



  /// ================= get categories API =================
  Future<void> getUserHomeCategories() async {
    isCatLoading.value = true;
    try {
      ApiResponse apiResponse = await userHomeRepo.getHomeCategory();
      debugPrint("===================== Get category Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        homeCategoriesModel.value = CategoryModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load category data');
      debugPrint("❌ Error: $e");
    } finally {
      isCatLoading.value = false;
    }
  }


  /// ================= get category wise services API =================
  Future<void> getCatWiseServicesInfo(String id) async {
    isServiceLoading.value = true;
    try {
      ApiResponse apiResponse = await userHomeRepo.getCatWiseServices(id);
      debugPrint("===================== Get services Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        serviceModel.value = ServiceModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load services data');
      debugPrint("❌ Error: $e");
    } finally {
      isServiceLoading.value = false;
    }
  }


  /// place order api ======================
  Future<bool> placeOrderInfo({
    required BuildContext context,
    required String serviceId,
    required String description,
    required String budget,
    required String timelineFrom,
    required String timelineTo,
    XFile? attachments,
  }) async {
    isPlaceOrderLoading.value = true;

    try {

      final apiResponse = await userHomeRepo.placeOrder(serviceId: serviceId, description: description, budget: budget, timelineFrom: timelineFrom, timelineTo: timelineTo, attachments: attachments);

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


      final errorMessage = responseData["message"] ?? "Place order failed";
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: errorMessage));
      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Place order Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isPlaceOrderLoading.value = false;
    }
  }

}