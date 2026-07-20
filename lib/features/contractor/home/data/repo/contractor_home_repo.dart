import 'package:dio/dio.dart';
import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';

class ContractorHomeRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  ContractorHomeRepo({required this.dioClient,required this.sharedPreferencesClass});

  /// for get suggested order
  Future<ApiResponse> getSuggestedOrder() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.suggestedOrder,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

/// for get featured orders
  Future<ApiResponse> getFeaturedOrders() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.promotedOrders,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// for get category
  Future<ApiResponse> getBrowseServices(String keyword,String serviceId,String status) async {
    try {
      Response response = await dioClient.get(
        "${AppConstants.baseUrl}${AppConstants.browseServices}?search=$keyword&service_id=$serviceId&status=$status",
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }




}

