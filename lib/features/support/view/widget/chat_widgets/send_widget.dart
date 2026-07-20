import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/features/support/controller/support_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';

class SupportSendMessageWidget extends StatefulWidget {

  const SupportSendMessageWidget({
    super.key,
  });

  @override
  State<SupportSendMessageWidget> createState() =>
      _SupportSendMessageWidgetState();
}

class _SupportSendMessageWidgetState
    extends State<SupportSendMessageWidget> {

  final TextEditingController _messageController =
  TextEditingController();

  final SupportController supportController =
  Get.find<SupportController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: 40,
      ),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.06),
            offset: const Offset(0, -4),
            blurRadius: 25,
          ),
        ],
      ),
      child: Row(
        children: [

          /// ================= ATTACH BUTTON =================
          GestureDetector(
            onTap: () async {
              await supportController.pickImage(ImageSource.gallery);
            },
            child: SvgPicture.asset(
              AppImages.attachButton,
              height: 44.h,
              width: 44.w,
            ),
          ),

          SizedBox(width: 10.w),

          /// ================= TEXT FIELD OR IMAGE PREVIEW =================
          Expanded(
            child: Obx(() {
              final image = supportController.selectedImage.value;

              if (image != null) {
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(image.path),
                        width: 90.w,
                        height: 90.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      right: 4,
                      top: 6,
                      child: GestureDetector(
                        onTap: () {
                          supportController.selectedImage.value = null;
                        },
                        child: const Icon(
                          Icons.highlight_remove_outlined,
                          size: 22,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                );
              }

              return CustomTextField(
                controller: _messageController,
                radius: 40.0,
                borderColor: Colors.transparent,
                fieldColor: const Color(0xfff8f9fa),
                hintText: "Type message here...",
              );
            }),
          ),

          SizedBox(width: 10.w),

          /// ================= SEND BUTTON =================
          Obx(() => GestureDetector(
            onTap: supportController.isSendSupportMessageLoading.value
                ? null
                : () async {
              var message = _messageController.text.trim();
              final image =
                  supportController.selectedImage.value;

              if (message.isEmpty && image == null) {
                return;
              }
              if(message.isEmpty) {
                message = '.';
              }

              bool success =
              await supportController.sendSupportMessageInfo(
                id: supportController.selectedSupportChatId.value.toString(),
                message: message,
                attachment: image,
              );

              if (success) {
                _messageController.clear();
                supportController.selectedImage.value = null;

                /// Refresh messages after send
                supportController.getSupportsCardDetailsInfo(
                    supportController.selectedSupportChatId);
              }
            },
            child: supportController
                .isSendSupportMessageLoading.value
                ? const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            )
                : SvgPicture.asset(
              AppImages.sendButton,
              height: 44.h,
              width: 44.w,
            ),
          )),
        ],
      ),
    );
  }
}
