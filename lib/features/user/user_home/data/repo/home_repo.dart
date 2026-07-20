import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';

class UserHomeRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  UserHomeRepo({required this.dioClient,required this.sharedPreferencesClass});

  /// for get category
  Future<ApiResponse> getHomeCategory() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getHomeCategories,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

/// for get category wise services
  Future<ApiResponse> getCatWiseServices(String id) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.categoryWiseServices + id,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// place order api
  Future<ApiResponse> placeOrder({
    required String serviceId,
    required String description,
    required String budget,
    required String timelineFrom,
    required String timelineTo,
    XFile? attachments,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'service_id': serviceId,
        'description': description,
        'budget': budget,
        'timeline_from': timelineFrom,
        'timeline_to' : timelineTo,
        if (attachments != null)
          'attachments': await MultipartFile.fromFile(
            attachments.path,
            filename: attachments.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.placeOrder,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}

