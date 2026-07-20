import 'package:dio/dio.dart';
import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';

class NotificationRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  NotificationRepo({required this.dioClient,required this.sharedPreferencesClass});

  /// for get notification
  Future<ApiResponse> getNotificationData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getNotification,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}

