import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/contractor/subscription_plan/data/model/wllet_model.dart';
import 'package:tapeit12/features/contractor/subscription_plan/data/repo/wallet_repo.dart';

import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';

class WalletController extends GetxController {

  final DioClient dioClient;
  final WalletRepo walletRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  WalletController({
    required this.dioClient,
    required this.walletRepo,
    required this.sharedPreferencesClass,
  });

  @override
  void onInit() {
    getWalletInfo();
    super.onInit();
  }

  var walletModel = Rxn<WalletModel>();
  var isGetWalletLoading = false.obs;
  var isDashboardLoading = false.obs;
  var isWithdrawLoading = false.obs;
  var stripeDashboardUrl = ''.obs;


  /// ================= get wallet api =================
  Future<void> getWalletInfo() async {
    isGetWalletLoading.value = true;
    try {
      ApiResponse apiResponse = await walletRepo.getWalletData();
      debugPrint("===================== Get wallet Response: ${apiResponse.response}");

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        walletModel.value = WalletModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load wallet data');
      debugPrint("❌ Error: $e");
    } finally {
      isGetWalletLoading.value = false;
    }
  }

  /// ================= get stripe dashboard api =================
  Future<bool> getStripeDashboardUrl() async {
    isDashboardLoading.value = true;
    try {
      ApiResponse apiResponse = await walletRepo.getStripeDashboard();
      debugPrint("===================== Get Stripe Dashboard Response: ${apiResponse.response}");

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        final responseData = apiResponse.response!.data;
        if (responseData['status'] == true && responseData['data'] != null) {
          stripeDashboardUrl.value = responseData['data']['accountUrl'].toString();
          return true;
        }
      }
      return false;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load dashboard');
      debugPrint("❌ Error: $e");
      return false;
    } finally {
      isDashboardLoading.value = false;
    }
  }

  /// ================= connect account api =================
  Future<bool> connectAccount() async {
    isDashboardLoading.value = true;
    try {
      ApiResponse apiResponse = await walletRepo.connectAccount();
      debugPrint("===================== Connect Account Response: ${apiResponse.response}");

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        final responseData = apiResponse.response!.data;
        if (responseData['status'] == true && responseData['data'] != null) {
          stripeDashboardUrl.value = responseData['data']['onboarding_url'] ?? responseData['data']['url'] ?? responseData['data']['accountUrl'].toString();
          return true;
        }
      }
      return false;
    } catch (e) {
      Get.snackbar('Error', 'Failed to connect account');
      debugPrint("❌ Error: $e");
      return false;
    } finally {
      isDashboardLoading.value = false;
    }
  }

  /// ================= withdraw api =================
  Future<ApiResponse> withdrawAmount(String amount) async {
    isWithdrawLoading.value = true;
    try {
      final data = {"amount": amount};
      ApiResponse apiResponse = await walletRepo.withdraw(data);
      debugPrint("===================== Withdraw Response: ${apiResponse.response}");

      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
        final responseData = apiResponse.response!.data;
        if (responseData['status'] == true) {
          getWalletInfo(); // Refresh balance
        }
      }
      return apiResponse;
    } catch (e) {
      debugPrint("❌ Error: $e");
      return ApiResponse(message: "An unexpected error occurred");
    } finally {
      isWithdrawLoading.value = false;
    }
  }
}
