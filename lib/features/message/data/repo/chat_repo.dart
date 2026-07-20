import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';

class ChatRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  ChatRepo({required this.dioClient,required this.sharedPreferencesClass});

  /// conversation list
  Future<ApiResponse> getConversationList() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.conversationList,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// conversation details
  Future<ApiResponse> getConversationDetail(dynamic id) async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.conversationDetail+id+'/message',
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// send message api
  Future<ApiResponse> sendMessage({
    required String conversationId,
    required String receiverId,
    required String orderId,
    required String messageType,
    required String message,
    required String offerId,
    XFile? file,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'conversation_id': conversationId,
        'receiver_id': receiverId,
        'order_id': orderId,
        'message_type': messageType,
        'message' : message,
        'offer_id' : offerId,
        if (file != null)
          'file': await MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.sendMessage,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// send custom offer
  Future<ApiResponse> customOffer({
    required String receiverId,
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
        'id': receiverId,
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
        AppConstants.baseUrl+AppConstants.sendCustomOffer,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// accept offer
  Future<ApiResponse> acceptRejectCancelCustomOrder({
    required String id,
    required String contractorId,
    required String status,
  }) async {

    try {
      FormData formData = FormData.fromMap({
        'offer_id': id,
        'contractor_id': contractorId,
        'offer_status' : status
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.acceptRejectCancelCustomOffer,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}

