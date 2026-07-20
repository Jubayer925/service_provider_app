import 'package:dio/dio.dart';
import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';

class UserOrderRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  UserOrderRepo({required this.dioClient,required this.sharedPreferencesClass});

  /// for get orders
  Future<ApiResponse> getOrdersData(String status) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getOrders + status,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// for get bidder list
  Future<ApiResponse> getBidderList(String id) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getBidderList + id,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for get budget list
  Future<ApiResponse> getBudgetAcceptList(String id) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getBudgetAcceptList + id,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  /// for get pending service details
  Future<ApiResponse> getPendingServiceDetails(String id) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.orderDetails + id,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// show others profile
  Future<ApiResponse> showOthersProfileData(String id) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.showOthersProfile + id,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// id wise profile details
  Future<ApiResponse> showIdWiseProfileDetails(String id) async {
    try {
      Response response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.idWiseProfileDetails}?user_id=$id",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// confirm order
  Future<ApiResponse> confirmOrder(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.confirmOrder,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// give review
  Future<ApiResponse> giveReview(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.sendReview,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }



  /// for get promoted packages list
  Future<ApiResponse> getPromotedPackages() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.promotedPackages,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for post promote
  Future<ApiResponse> promote(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.promote,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}

