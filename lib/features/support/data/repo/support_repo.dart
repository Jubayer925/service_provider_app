import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';


class SupportRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  SupportRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for get support cards
  Future<ApiResponse> getSupportCards() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.supportCards,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for get support card details
  Future<ApiResponse> getSupportCardDetails(dynamic id) async {
    try {
      Response response = await dioClient.get(
        '${AppConstants.baseUrl}${AppConstants.supportCardDetail}$id',
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// create card api
  Future<ApiResponse> createSupportCard({
    required String topic,
    required String subject,
    required String description,
    XFile? image,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'category': topic,
        'subject': subject,
        'message': description,
        if (image != null)
          'attachment': await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.supportCards,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for get faq customer
  Future<ApiResponse> getCustomerFaq() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.customerFaq,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for get faq contractor
  Future<ApiResponse> getContractorFaq() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.contractorFaq,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// send support message api
  Future<ApiResponse> sendSupportMessage({
    required String id,
    required String message,
    XFile? attachment,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'message': message,
        if (attachment != null)
          'attachment': await MultipartFile.fromFile(
            attachment.path,
            filename: attachment.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        '${AppConstants.baseUrl}${AppConstants.sendSupportMessage}$id/reply',
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}

