import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/features/message/controller/chat_controller.dart';
import 'package:tapeit12/features/message/view/screen/contractor_custom_offer_screen.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';
import '../../../user/user_home/controller/user_home_controller.dart';
import '../../../user_type_controller/user_type_controller.dart';

class SendMessageWidget extends StatelessWidget {
  final bool? forceCustomHide;
    SendMessageWidget({super.key, this.forceCustomHide = false,});
   final UserTypeController userTypeController = Get.find<UserTypeController>();
   final ChatController chatController = Get.find<ChatController>();


   final TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 40),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.06),
            offset: const Offset(0, -4),
            blurRadius: 25,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          forceCustomHide == false? SizedBox(
            child: userTypeController.userType.value.toString() == "contractor"? GestureDetector(
              onTap: () async {
                chatController.tempLoading.value = true;
                final UserHomeController controller = Get.find<UserHomeController>();
                await controller.getUserHomeCategories();
                await controller.getCatWiseServicesInfo(controller.homeCategoriesModel.value?.data[0].id.toString() ??"");
                chatController.tempLoading.value = false;

                Get.toNamed(ContractorCustomOffer.routeName);
              },
              child: Obx(() {
                if(chatController.tempLoading.value) {
                  return SizedBox(height: 24, child: Center(child: CircularProgressIndicator(),),);
                }

                return Row(
                  children: [
                    Icon(Icons.add, size: 20, color: AppColors.primaryColor,),
                    SizedBox(width: 4.w,),
                    Text(
                      "Create an Offer",
                      style: AppTextStyle.style(fontSize: 14.sp,fontWeight: FontWeight.w400, color: AppColors.primaryColor),
                    ),
                  ],
                );
              }
              ),
            ) : SizedBox(),
          )  : SizedBox(),
          SizedBox(height: 16.h,),
          Row(
            children: [
              GestureDetector(
                  onTap: () {
                    _showPicker(context, chatController);
                    print("=================" + chatController.myId.toString());
                  },
                  child: SvgPicture.asset(AppImages.attachButton, height: 44.h, width: 44.w,)),
              SizedBox(width: 10.w,),
              Obx(() {

                if(chatController.selectedImage.value != null) {
                  messageController.text = '';
                  return Expanded(child: SizedBox(child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Stack(
                        children: [
                          Image.file(
                            File(chatController.selectedImage.value!.path),
                            fit: BoxFit.cover,
                            width: 90.w,
                            height: 90.h,
                          ),
                          Positioned(right: 4, top: 6,child: GestureDetector(
                            onTap: () {
                              chatController.selectedImage.value = null;
                            },
                              child: Icon(Icons.highlight_remove_outlined, size: 22,color: Colors.white,)),)
                        ],
                      )
                    ),
                  ),));
                }

                  return Expanded(
                    child: CustomTextField(
                      controller: messageController,
                      radius: 40.0,
                      borderColor: Colors.transparent,
                      fieldColor: Color(0xfff8f9fa),
                      hintText: "Type message here...",
                    ),
                  );
                }
              ),
              SizedBox(width: 10.w,),
              Obx(() {
                if(chatController.isSendLoading.value) {
                  return ClipOval(child: Container(color: AppColors.primaryColor, height: 44.h, width: 44.w, child: Padding(padding: EdgeInsets.all(4), child: Center(
                    child: CircularProgressIndicator( color: Colors.white,),
                  ),),),);
                }

                  return GestureDetector(
                    onTap: () async {
                      if(kDebugMode) {
                        print("conversation id is : ${chatController.conversationId.toString()}");
                        print("receiver id is : ${chatController.receiverId.toString()}");
                        print("message is : ${messageController.text.toString()}");
                      }

                      if(messageController.text.isNotEmpty) {
                        final success = await chatController.sendMessageInfo(
                            conversationId: chatController.conversationId.toString(),
                            receiverId: chatController.receiverId.toString(),
                            orderId: '',
                            messageType: 'text',
                            message: messageController.text.toString(),
                            offerId: ''
                        );

                        messageController.text = '';
                        if(success) {
                          //chatController.getConversationDetailsApi(chatController.conversationId.toString());
                        }
                      } else {
                        if(chatController.selectedImage.value != null) {
                          final success = await chatController.sendMessageInfo(
                              conversationId: chatController.conversationId.toString(),
                              receiverId: chatController.receiverId.toString(),
                              orderId: '',
                              messageType: 'image',
                              message: '',
                              offerId: '',
                            file: chatController.selectedImage.value
                          );

                          chatController.selectedImage.value = null;
                          if(success) {
                            //chatController.getConversationDetailsApi(chatController.conversationId.toString());
                          }
                        }
                      }
                    },
                      child: SvgPicture.asset(AppImages.sendButton, height: 44.h, width: 44.w,));
                }
              ),
          
            ],
          ),
        ],
      ),
    );
  }


    void _showPicker(BuildContext context, ChatController controller) {
      showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Gallery'),
                  onTap: () {
                    controller.pickImage(ImageSource.gallery, isFront: true);
                    Navigator.of(context).pop();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text('Camera'),
                  onTap: () {
                    controller.pickImage(ImageSource.camera, isFront: true);
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        },
      );
    }

}
