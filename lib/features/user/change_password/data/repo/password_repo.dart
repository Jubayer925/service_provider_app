import 'package:dio/dio.dart';

import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';


class PasswordRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  PasswordRepo({required this.dioClient,required this.sharedPreferencesClass});

  /// change password
  Future<ApiResponse> changePassword({
    required String oldPass,
    required String newPass,
    required String passConfirm,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'old_password': oldPass,
        'password': newPass,
        'password_confirmation' : passConfirm,
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.changePassword,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}

