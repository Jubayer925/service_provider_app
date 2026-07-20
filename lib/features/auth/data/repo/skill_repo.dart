import 'package:dio/dio.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../core/network/remote/exception/api_error_handler.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/helper/sharepreference_class.dart';

class SkillRepo{

  DioClient dioClient;
  final SharedPreferencesClass sharedPreferencesClass;
  SkillRepo({required this.dioClient,required this.sharedPreferencesClass});


  /// for get all skill
  Future<ApiResponse> getAllSkill() async {
    try {
      Response response = await dioClient.get(
        AppConstants.baseUrl+AppConstants.getAllSkill,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// add skill
  Future<ApiResponse> addSkill(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addSkill,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


  /// update skill
  Future<ApiResponse> updateSkill(var data) async {
    try {
      Response response = await dioClient.post(
        AppConstants.baseUrl+AppConstants.addSkill,
        data: data,
      );
      return ApiResponse.withSuccess(response);
    } catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getErrorResponse(error: e));
    }
  }


}

