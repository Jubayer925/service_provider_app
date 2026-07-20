import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/base_response/api_response.dart';
import '../../../../../core/network/remote/dio/dio_client.dart';
import '../../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';


class ProfileRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  ProfileRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for get profile
  Future<ApiResponse> getProfileData() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getProfile,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

  /// for switch profile
  Future<ApiResponse> switchProfile(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.switchProfile,
        data: data
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// edit profile api
  Future<ApiResponse> editProfile({
    required String firstName,
    required String lastName,
    required String email,
    XFile? image,
  }) async {

    try {
      // Prepare FormData
      FormData formData = FormData.fromMap({
        'bio': '',
        '_method': 'PUT',
        'email': email,
        'last_name': lastName,
        'first_name' : firstName,
        if (image != null)
          'avatar': await MultipartFile.fromFile(
            image.path,
            filename: image.path.split('/').last,
          ),
      });

      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.getProfile,
        data: formData,
      );

      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }

}

