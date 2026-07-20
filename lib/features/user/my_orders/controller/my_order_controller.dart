import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/contractor/home/data/repo/contractor_home_repo.dart';
import 'package:tapeit12/features/user/my_orders/data/model/bidder_list_model.dart';
import 'package:tapeit12/features/user/my_orders/data/model/budget_accepted_list_model.dart';
import 'package:tapeit12/features/user/my_orders/data/model/orders_model.dart';
import 'package:tapeit12/features/user/my_orders/data/model/pending_service_model.dart';
import 'package:tapeit12/features/user/my_orders/data/repo/my_orders_repo.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../profile/controller/edit_profile_controller.dart';
import '../data/model/promoted_packeges_model.dart';


class MyOrderController extends GetxController {

  final DioClient dioClient;
  final UserOrderRepo orderRepo;
  final ContractorHomeRepo contractorHomeRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  MyOrderController({
    required this.dioClient,
    required this.orderRepo,
    required this.sharedPreferencesClass, required this.contractorHomeRepo,
  });


  // for review
  var selectedRating = 0.obs;
  TextEditingController reviewMessageController = TextEditingController();

  /// for order confirm
  var userId = ''.obs;
  var amount = ''.obs;
  var orderId = ''.obs;
  var promotionStripeUrl = ''.obs; // for promote stripe url from api response
  var confirmOrderStripeUrl = ''.obs; // for confirm order stripe url from api response


  var ordersModel = Rxn<OrdersModel>();
  var bidderListModel = Rxn<BidderListModel>();
  var budgetAcceptModel = Rxn<BudgetAcceptedModel>();
  var pendingServiceModel = Rxn<PendingServiceModel>();
  var promotedPackagesModel = Rxn<PromotedPackagesModel>();


  var isPromotedListLoading = false.obs;
  var isPromoteOrderLoading = false.obs;
  var isConfrifmLoading = false.obs;
  var isReviewSending = false.obs;
  var isOrderGetLoading = false.obs;
  var isBidderListLoading = false.obs;
  var isBudgetAcceptLoading = false.obs;
  var isServiceDetailsLoading = false.obs;
  var selectedTab = 0.obs;


/// ============ bidding history ====================== ///
 var selectedBidTab = "bid".obs;


  /// ================= get orderList API =================
  Future<void> getUserOrderList(String status) async {
    Future.microtask(() => isOrderGetLoading.value = true);
    try {
      ApiResponse apiResponse = await orderRepo.getOrdersData(status);
      debugPrint("===================== Get orders Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        ordersModel.value = OrdersModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load orders data');
      debugPrint("❌ Error: $e");
    } finally {
      isOrderGetLoading.value = false;
    }
  }

  /// get list of orders for contractor
  Future<void> getContractorOrdersInfo(String keyword, String serviceId,String status) async {
    Future.microtask(() => isOrderGetLoading.value = true);
    try {
      ApiResponse apiResponse = await contractorHomeRepo.getBrowseServices(keyword, serviceId,status);
      debugPrint("===================== Get browse orders Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        ordersModel.value = OrdersModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load browser data');
      debugPrint("❌ Error: $e");
    } finally {
      isOrderGetLoading.value = false;
    }
  }


  /// ================= get bidder list API =================
  Future<void> getBidderList(String id) async {
    isBidderListLoading.value = true;
    try {
      ApiResponse apiResponse = await orderRepo.getBidderList(id);
      debugPrint("===================== Get bidder list Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        bidderListModel.value = BidderListModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load bidder list data');
      debugPrint("❌ Error: $e");
    } finally {
      isBidderListLoading.value = false;
    }
  }


  /// ================= get budget list API =================
  Future<void> getBudgetListInfo(String id) async {
    isBudgetAcceptLoading.value = true;
    try {
      ApiResponse apiResponse = await orderRepo.getBudgetAcceptList(id);
      debugPrint("===================== Get budget accept list Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        budgetAcceptModel.value = BudgetAcceptedModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load budget accept list data');
      debugPrint("❌ Error: $e");
    } finally {
      isBudgetAcceptLoading.value = false;
    }
  }


  /// ================= get service details api =================
  Future<void> getServiceDetailsInfo(String id) async {
    isServiceDetailsLoading.value = true;
    try {
      ApiResponse apiResponse = await orderRepo.getPendingServiceDetails(id);
      debugPrint("===================== Get service details Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        pendingServiceModel.value = PendingServiceModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load service details data');
      debugPrint("❌ Error: $e");
    } finally {
      isServiceDetailsLoading.value = false;
    }
  }



  /// ================= get promoted list api =================
  Future<void> getPromotedList() async {
    isPromotedListLoading.value = true;
    try {
      ApiResponse apiResponse = await orderRepo.getPromotedPackages();
      debugPrint("===================== Get promoted list Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        promotedPackagesModel.value = PromotedPackagesModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load promoted list');
      debugPrint("❌ Error: $e");
    } finally {
      isPromotedListLoading.value = false;
    }
  }



  /// confirm order api ======================
  Future<bool> confirmOrderInfo({
    required String orderId,
    //required String bidAmount,
    required String userId,
  }) async {
    isConfrifmLoading.value = true;

    try {
      // Call API
      final data = {
        "order_id": orderId,
        "receiver_id": userId,
        //"bid_amount": bidAmount,
      };

      final apiResponse = await orderRepo.confirmOrder(data);

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        // Get.snackbar('Error', apiResponse.message ?? 'Server connection failed',);
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 && responseData["data"]["checkout_url"] != null ) {
        confirmOrderStripeUrl.value = responseData["data"]["checkout_url"].toString();
        if(kDebugMode){
          print("Confirm order stripe url is ==========: ${confirmOrderStripeUrl.value}");
        }

        await dioClient.updateHeader();
        return true;
      }


      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Order Confirm Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isConfrifmLoading.value = false;
    }
  }


  /// send review api ======================
  Future<bool> sendReviewInfo({
    required dynamic orderId,
    required dynamic id,
    required dynamic reviewMessage,
    required dynamic rating,

  }) async {
    isReviewSending.value = true;

    try {
      // Call API
      final data = {
        "order_id": orderId,
        "id": id,
        "review_message": reviewMessage,
        "rating": rating,
      };

      final apiResponse = await orderRepo.giveReview(data);

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        // Get.snackbar('Error', apiResponse.message ?? 'Server connection failed',);
        return false;
      }

      if (apiResponse.response!.statusCode == 200 ) {
        await dioClient.updateHeader();
        return true;
      }


      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Send Review Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isReviewSending.value = false;
    }
  }


  /// promote order api ======================
  Future<bool> promoteOrderInfo({
    required dynamic orderId,
    required String packageId,
  }) async {
    isPromoteOrderLoading.value = true;

    try {
      // Call API
      final data = {
        "order_id": orderId,
        "package_id": packageId,
      };

      final apiResponse = await orderRepo.promote(data);

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        // Get.snackbar('Error', apiResponse.message ?? 'Server connection failed',);
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 && responseData["data"]["checkout_url"] != null ) {
        promotionStripeUrl.value = responseData["data"]["checkout_url"].toString();
        if(kDebugMode){
          print("Promotion stripe url is ==========: ${promotionStripeUrl.value}");
        }

        await dioClient.updateHeader();
        return true;
      }


      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Order promote Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isPromoteOrderLoading.value = false;
    }
  }


}
