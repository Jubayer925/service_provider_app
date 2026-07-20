import 'package:dio/dio.dart';

import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';


class WalletRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  WalletRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for get wallet
  Future<ApiResponse> getWalletData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getWallet,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for get stripe dashboard
  Future<ApiResponse> getStripeDashboard() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl + AppConstants.getStripeDashboard,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for connect account
  Future<ApiResponse> connectAccount() async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.connectAccount,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for withdraw
  Future<ApiResponse> withdraw(Map<String, dynamic> data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl + AppConstants.withdraw,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}
