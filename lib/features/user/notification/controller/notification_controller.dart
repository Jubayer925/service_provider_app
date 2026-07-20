import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/user/notification/data/model/notification_model.dart';
import 'package:tapeit12/features/user/notification/data/notification_repo/notification_repo.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../profile/controller/edit_profile_controller.dart';

class NotificationController extends GetxController {

  final DioClient dioClient;
  final NotificationRepo notificationRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  NotificationController({
    required this.dioClient,
    required this.notificationRepo,
    required this.sharedPreferencesClass,
  });

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }


  var isNotificationLoading = false.obs;
  var notificationModel = Rxn<NotificationModel>();



  /// ================= get notification API =================
  Future<void> getNotifications() async {
    isNotificationLoading.value = true;
    try {
      ApiResponse apiResponse = await notificationRepo.getNotificationData();
      debugPrint("===================== Get notification Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        notificationModel.value = NotificationModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load notification data');
      debugPrint("❌ Error: $e");
    } finally {
      isNotificationLoading.value = false;
    }
  }
}