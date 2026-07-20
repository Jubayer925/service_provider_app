import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tapeit12/features/message/data/model/conversation_detail_model.dart';
import 'package:tapeit12/features/message/data/model/conversation_list_model.dart' hide Datum;
import 'package:tapeit12/features/message/data/repo/chat_repo.dart';
import '../../../../core/base_response/api_response.dart';
import '../../../../core/network/remote/dio/dio_client.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../user/profile/controller/edit_profile_controller.dart';
import 'dart:async';
import 'dart:convert';
import 'package:dart_pusher_channels/dart_pusher_channels.dart';

class ChatController extends GetxController {

  final DioClient dioClient;
  final ChatRepo chatRepo;
  final SharedPreferencesClass sharedPreferencesClass;

  ChatController({
    required this.dioClient,
    required this.chatRepo,
    required this.sharedPreferencesClass,
  });

  var myId = "".obs;

  // order id only for order base message
  var orderId = "".obs;

  var authToken = "".obs;
  var otherName = "".obs;
  var otherImage = "".obs;
  var conversationId = "".obs;
  var receiverId = "".obs;

  var tempLoading = false.obs;

  var isConversationListLoading = false.obs;
  var isDetailsLoading = false.obs;
  var isSendLoading = false.obs;
  var isCustomOfferLoading = false.obs;
  var isAcceptOfferLoading = false.obs;
  var isRejectOfferLoading = false.obs;

  var isRevisionLoading = false.obs;
  var isAcceptOrderLoading = false.obs;

  var conversationListModel = Rxn<ConversationListModel>();
  var conversationDetailsModel = Rxn<ConversationDetailModel>();

  @override
  void onInit() {
    // TODO: implement onInit
    setTokenAndId();
    super.onInit();
  }

  Future<void> setTokenAndId() async {
    String? token = await SharedPreferencesClass.getValue(AppConstants.token);
    authToken.value = token.toString();
    String? id = await SharedPreferencesClass.getValue(AppConstants.userId);
    myId.value = id.toString();
  }

  final ImagePicker _picker = ImagePicker();
  var selectedImage = Rxn<XFile>();
  Future<void> pickImage(ImageSource source, {required bool isFront}) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      selectedImage.value = pickedFile;

    }
  }

  // Pusher
  PusherChannelsClient? _pusherClient;
  StreamSubscription? _connectionSubs;
  StreamSubscription<ChannelReadEvent>? _channelEventSubs;


  /// ================= get conversation list API =================
  Future<void> getConversationListInfo() async {
    isConversationListLoading.value = true;
    try {
      ApiResponse apiResponse = await chatRepo.getConversationList();
      debugPrint("===================== Get conversation list response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        conversationListModel.value = ConversationListModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load conversation data');
      debugPrint("❌ Error: $e");
    } finally {
      isConversationListLoading.value = false;
    }
  }


  /// ================= get conversation details api =================
  Future<void> getConversationDetailsApi(dynamic id) async {
    //isDetailsLoading.value = true;
    try {
      ApiResponse apiResponse = await chatRepo.getConversationDetail(id);
      debugPrint("===================== Get conversation details response: ${apiResponse.response}");

      handleTokenExpiration(apiResponse);

      if (apiResponse.response != null &&
          apiResponse.response!.statusCode == 200) {
        conversationDetailsModel.value = ConversationDetailModel.fromJson(apiResponse.response!.data);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load conversation data');
      debugPrint("❌ Error: $e");
    } finally {
      isDetailsLoading.value = false;
    }
  }


  /// send message api ======================
  Future<bool> sendMessageInfo({
    required String conversationId,
    required String receiverId,
    required String orderId,
    required String messageType,
    required String message,
    required String offerId,
    XFile? file,
  }) async {
    isSendLoading.value = true;

    try {

      // Call API
      final apiResponse = await chatRepo.sendMessage(
          conversationId: conversationId,
          receiverId: receiverId,
          orderId: orderId,
          messageType: messageType,
          message: message,
          offerId: offerId,
        file: file
      );

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed',);
        return false;
      }

      if (apiResponse.response!.statusCode == 200 ) {
        await dioClient.updateHeader();
        return true;
      }

      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("send message Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isSendLoading.value = false;
    }
  }


  /// place custom offer api ======================
  Future<bool> placeCustomOfferInfo({
    required BuildContext context,
    required String receiverId,
    required String serviceId,
    required String description,
    required String budget,
    required String timelineFrom,
    required String timelineTo,
    XFile? attachments,
  }) async {
    isCustomOfferLoading.value = true;

    try {

      final apiResponse = await chatRepo.customOffer(receiverId: receiverId, serviceId: serviceId, description: description, budget: budget, timelineFrom: timelineFrom, timelineTo: timelineTo, attachments: attachments);

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed',);
        return false;
      }

      final responseData = apiResponse.response!.data;
      if (apiResponse.response!.statusCode == 200 ) {
        final id = responseData["data"]["id"] ??"";
        if(id!= "") {
          if(kDebugMode) {
            print("offer id is ==============: $id");
          }

          sendMessageInfo(
              conversationId: conversationId.value.toString(),
              receiverId: receiverId,
              orderId: '',
              messageType: 'offer',
              message: '',
              offerId: id.toString()
          );
        }

        await dioClient.updateHeader();
        return true;
      }


      final errorMessage = responseData["message"] ?? "Custom offer failed";
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: errorMessage));
      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("Place order Error: $e\n$stackTrace");
      }
      Get.snackbar(
        'Error', 'An unexpected error occurred. Please try again.',
      );
      return false;
    } finally {
      isCustomOfferLoading.value = false;
    }
  }


  /// accept custom offer api ======================
  Future<bool> acceptCustomOfferInfo({
    required String offerId,
    required String contractorId,
    required String status
  }) async {
    //isAcceptOfferLoading.value = true; loading calling from widget

    try {

      // Call API
      final apiResponse = await chatRepo.acceptRejectCancelCustomOrder(id: offerId, contractorId: contractorId, status: status, );

      if (kDebugMode) {
        print("API Response: ${apiResponse.message}");
        print("API Response Data: ${apiResponse.response?.data}");
      }

      if (apiResponse.response == null) {
        Get.snackbar('Error', apiResponse.message ?? 'Server connection failed',);
        return false;
      }

      if (apiResponse.response!.statusCode == 200 ) {
        await dioClient.updateHeader();
        return true;
      }

      return false;

    } catch (e, stackTrace) {
      if (kDebugMode) {
        print("send message Error: $e\n$stackTrace");
      }

      return false;
    } finally {
      //isAcceptOfferLoading.value = false;
    }
  }


  /// ================ for socket ======================
  void initializeSocket(String conversationId) {

    disconnectSocket();

    const options = PusherChannelsOptions.fromHost(
      scheme: 'wss',
      host: 'reverb.lorimovers.com',
      port: 443,
      key: 'h8j1bvm0d1zyoxybcesv',
      shouldSupplyMetadataQueries: true,
      metadata: PusherChannelsOptionsMetadata.byDefault(),
    );

    _pusherClient = PusherChannelsClient.websocket(
      options: options,
      connectionErrorHandler: (exception, trace, refresh) async {
        print('Connection error: $exception');
        await Future.delayed(const Duration(seconds: 2));
        refresh();
      },
    );

    final channel = _pusherClient!.privateChannel(
      "conversation.$conversationId",
      authorizationDelegate:
      EndpointAuthorizableChannelTokenAuthorizationDelegate.forPrivateChannel(
        authorizationEndpoint:
        Uri.parse("https://tapeitbackend.thesyndicates.team/api/broadcasting/auth"),
        headers: {
          "Authorization":
          "Bearer $authToken",
        },
      ),
    );

    _connectionSubs = _pusherClient!.onConnectionEstablished.listen((_) {
          print("✅ Connected to Reverb");
          channel.subscribeIfNotUnsubscribed();
        });

    _channelEventSubs = channel.bind('message.sent').listen((event) {
          try {
            if (event.data != null) {
              final decoded = json.decode(event.data!);
              final messageData = decoded["message"];

              print("🔥 New message received: $messageData");

              final newMessage = Datum.fromJson(messageData);

              conversationDetailsModel.value?.data?.insert(0, newMessage);

              conversationDetailsModel.refresh();
            }
          } catch (e) {
            print("❌ Error parsing socket message: $e");
          }
        });


    _pusherClient!.connect();
  }


  void disconnectSocket() {
    _connectionSubs?.cancel();
    _channelEventSubs?.cancel();
    _pusherClient?.disconnect();
  }



}