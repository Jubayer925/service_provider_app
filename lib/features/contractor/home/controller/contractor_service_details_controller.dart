import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/contractor/home/data/model/service_details_midel.dart';
import 'package:tapeit12/features/contractor/home/data/repo/contractor_service_details_repo.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../user/my_orders/data/model/bidder_list_model.dart';
import '../../../user/my_orders/data/repo/my_orders_repo.dart';
import '../../../user/profile/controller/edit_profile_controller.dart';
import '../data/model/customer_profile_info.dart';

class ContractorServiceDetailsController extends GetxController {

  final DioClient dioClient;
  final UserOrderRepo orderRepo;
  final ContractorServiceDetailsRepo contractorServiceDetailsRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  ContractorServiceDetailsController({
    required this.dioClient,
    required this.orderRepo,
    required this.contractorServiceDetailsRepo,
    required this.sharedPreferencesClass,
  });

  // for review
  var selectedRating = 0.obs;
  TextEditingController reviewMessageController = TextEditingController();

  var selectedOrderId = "".obs;

  var isAddBidLoading = false.obs;
  var isEditBidLoading = false.obs;
  var isAcceptLoading = false.obs;
  var isServiceDetailsLoading = false.obs;
  var isBidderListLoading = false.obs;
  var isCustomerProfileLoading = false.obs;


  var serviceDetailsModel = Rxn<ContractorServiceDetailsModel>();
  var bidderListModel = Rxn<BidderListModel>();
  var customerProfileModel = Rxn<CustomerProfileInfoModel>();



  /// get service details api
  Future<void> getServiceDetailsInfo(String serviceId) async {
    isServiceDetailsLoading.value = true;
    try {
      ApiResponse apiResponse = await contractorServiceDetailsRepo.getServiceDetails(serviceId);
      debugPrint("===================== Get service details Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        serviceDetailsModel.value = ContractorServiceDetailsModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      debugPrint("❌ Error: $e");
    } finally {
     isServiceDetailsLoading.value = false;
    }
  }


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



  /// add accept budget api
  Future<bool> acceptBudgetInfo(
      String orderId,
      ) async {
    try {
      final data = {
        "order_id": orderId,
      };

      isAcceptLoading.value=true;

      final apiResponse = await contractorServiceDetailsRepo.acceptBudget(data);


      isAcceptLoading.value= false;
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        return false;
      }

      if (apiResponse.response!.statusCode == 200 ) {

        await dioClient.updateHeader();
        return true;
      }

      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Accept budget Error: $e\n$stackTrace");
      }
      return false;
    }
  }


  /// add bid api
  Future<bool> addBidInfo(
      String orderId,
      String bidAmount,
      ) async {
    try {
      final data = {
        "order_id": orderId,
        "bid_amount": bidAmount
      };

      isAddBidLoading.value=true;

      final apiResponse = await contractorServiceDetailsRepo.addBid(data);


      isAddBidLoading.value= false;
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 ) {

        await dioClient.updateHeader();
        return true;
      }

      final errorMessage = responseData["message"] ?? "Add bid pass failed";
      Get.snackbar('Error', errorMessage);
      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Add bid pass Error: $e\n$stackTrace");
      }
      return false;
    }
  }

  /// add bid api
  Future<bool> editBidInfo(
      final dynamic data
      ) async {
    try {

      isEditBidLoading.value=true;

      final apiResponse = await contractorServiceDetailsRepo.editBid(data,selectedOrderId.toString());


      isEditBidLoading.value= false;
      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
      }

      if (apiResponse.response == null) {
        return false;
      }

      if (apiResponse.response!.statusCode == 200 ) {

        await dioClient.updateHeader();
        return true;
      }

      return false;
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Edit bid Error: $e\n$stackTrace");
      }
      return false;
    }
  }


  /// ================= get customer profile info API =================
  Future<void> getCustomerProfileInfo(String id) async {
    isCustomerProfileLoading.value = true;
    try {
      ApiResponse apiResponse = await contractorServiceDetailsRepo.getCustomerProfileData(id);
      debugPrint("===================== Get customer profile Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        customerProfileModel.value = CustomerProfileInfoModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load customer profile data');
      debugPrint("❌ Error: $e");
    } finally {
      isCustomerProfileLoading.value = false;
    }
  }

}