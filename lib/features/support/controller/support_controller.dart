

import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tapeit12/features/support/data/model/card_details_model.dart';
import 'package:tapeit12/features/support/data/model/faq_model.dart';
import 'package:tapeit12/features/support/data/model/support_card_model.dart';
import 'package:tapeit12/features/support/data/repo/support_repo.dart';
import '../../../core/base_response/api_response.dart';
import '../../../core/network/remote/dio/dio_client.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../user/profile/controller/edit_profile_controller.dart';

class SupportController extends GetxController {

  final DioClient dioClient;
  final SupportRepo supportRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  SupportController({
    required this.dioClient,
    required this.supportRepo,
    required this.sharedPreferencesClass,
  });



  var userType = "".obs;
  var selectedTab = 'support'.obs;
  var selectedSupportChatId = ''.obs;

  var isFaqLoading = false.obs;
  var isSupportCardLoading = false.obs;
  var isCardCreatingLoading = false.obs;
  var isCardDetailsLoading = false.obs;
  var isSendSupportMessageLoading = false.obs;


  void toggleTab(String value) {
    selectedTab.value = value;
  }


  var supportCardModel = Rxn<SupportCardModel>();
  var supportCardDetailsModel = Rxn<SupportCardDetailsModel>();
  var faqModel = Rxn<FaqModel>();
  var selectedTopic = ''.obs;
  final List<String> topics = [
    'Refund',
    'Cancel',
    'Cheating',
    'Technical ',
    'Withdraw',
  ];

  var expandedFaqIndex = (-1).obs;

  void toggleFaq(int index) {
    if (expandedFaqIndex.value == index) {
      expandedFaqIndex.value = -1; // close
    } else {
      expandedFaqIndex.value = index; // open
    }
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getSupportsCardInfo();
    loadUserType();
    super.onInit();
  }

  /// =============== for image ======================= ///
  final ImagePicker _picker = ImagePicker();
  var selectedImage = Rxn<XFile>();

  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = pickedFile;
    }
  }

  void loadUserType() async {
    final user = await SharedPreferencesClass.getValue(AppConstants.profileType);
    if(kDebugMode) {print("get value user type is ==========: $user");}
    userType.value = user.toString();

    if(userType.value == "customer"){
      getCustomerFaqInfo();
    } else {
      getContractorFaqInfo();
    }
  }



  /// ================= get support cards API =================
  Future<void> getSupportsCardInfo() async {
    isSupportCardLoading.value = true;
    try {
      ApiResponse apiResponse = await supportRepo.getSupportCards();
      debugPrint("===================== Get Profile Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        supportCardModel.value = SupportCardModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Failed to load support data');
      debugPrint("❌ Error: $e");
    } finally {
      isSupportCardLoading.value = false;
    }
  }


  /// ================= get support cards details api =================
  Future<void> getSupportsCardDetailsInfo(dynamic id) async {
    isCardDetailsLoading.value = true;
    try {
      ApiResponse apiResponse = await supportRepo.getSupportCardDetails(id);
      debugPrint("===================== Get support details Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        supportCardDetailsModel.value = SupportCardDetailsModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Failed to load support data');
      debugPrint("❌ Error: $e");
    } finally {
      isCardDetailsLoading.value = false;
    }
  }


  /// create card api ======================
  Future<bool> createNewCardInfo({
    required String topic,
    required String subject,
    required String details,
    XFile? image,
  }) async {
    isCardCreatingLoading.value = true;

    try {
      // Show loading dialog
      // Get.dialog(
      //   LoadingDialog(loadText: "Creating New Support..."),
      //   barrierDismissible: false,
      // );

      // Call API
      final apiResponse = await supportRepo.createSupportCard(
        topic: topic,
        subject: subject,
        description: details,
        image: image,
      );

      if (Get.isDialogOpen == true) {
        Get.back();
      }

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        Fluttertoast.showToast(msg: apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 ) {
        await dioClient.updateHeader();
        return true;
      }


      final errorMessage = responseData["message"] ?? "Support card create failed";
      Fluttertoast.showToast(msg: errorMessage);
      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Support card create Error: $e\n$stackTrace");
      }
      Fluttertoast.showToast(msg: 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isCardCreatingLoading.value = false;
    }
  }

  /// ================= get customer faq =================
  Future<void> getCustomerFaqInfo() async {
    isFaqLoading.value = true;
    try {
      ApiResponse apiResponse = await supportRepo.getCustomerFaq();
      debugPrint("===================== Get customer faq Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        faqModel.value = FaqModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Failed to load faq data');
      debugPrint("❌ Error: $e");
    } finally {
      isFaqLoading.value = false;
    }
  }

  /// ================= get contractor faq =================
  Future<void> getContractorFaqInfo() async {
    isFaqLoading.value = true;
    try {
      ApiResponse apiResponse = await supportRepo.getContractorFaq();
      debugPrint("===================== Get contractor faq Response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        faqModel.value = FaqModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Failed to load faq data');
      debugPrint("❌ Error: $e");
    } finally {
      isFaqLoading.value = false;
    }
  }


  /// send support message ======================
  Future<bool> sendSupportMessageInfo({
    required String id,
    required String message,
    XFile? attachment,
  }) async {
    isSendSupportMessageLoading.value = true;

    try {
      // Call API
      final apiResponse = await supportRepo.sendSupportMessage(
        id: id,
        message: message,
        attachment: attachment
      );

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        Fluttertoast.showToast(msg: apiResponse.message ?? 'Server connection failed');
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 ) {
        await dioClient.updateHeader();
        return true;
      }


      final errorMessage = responseData["message"] ?? "Support send message failed";
      Fluttertoast.showToast(msg: errorMessage);
      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Support send message Error: $e\n$stackTrace");
      }
      Fluttertoast.showToast(msg: 'An unexpected error occurred. Please try again.');
      return false;
    } finally {
      isSendSupportMessageLoading.value = false;
    }
  }

}