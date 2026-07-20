import 'package:dio/dio.dart';
import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';

class ContractorServiceDetailsRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  ContractorServiceDetailsRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for get service details
  Future<ApiResponse> getServiceDetails(String serviceId) async {
    try {
      Response response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.serviceDetails}$serviceId",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// for add bid
  Future<ApiResponse> addBid(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addBid,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for edit bid
  Future<ApiResponse> editBid(var data, String id) async {
    try {
      Response response = await dioClient.put(
        '${AppConstants.baseUrl}${AppConstants.editBid}$id',
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for accept budget
  Future<ApiResponse> acceptBudget(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.acceptBudget,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// for get customer profile
  Future<ApiResponse> getCustomerProfileData(String id) async {
    try {
      Response response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.customerProfileInfo}$id",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}

