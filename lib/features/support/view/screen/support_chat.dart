import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/support/controller/support_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../widget/chat_widgets/my.dart';
import '../widget/chat_widgets/other.dart';
import '../widget/chat_widgets/send_widget.dart';
import '../widget/chat_widgets/status.dart';


class SupportChat extends StatefulWidget {
  static const String routeName = "/support_chat";
  const SupportChat({super.key});

  @override
  State<SupportChat> createState() => _SupportChatState();
}

class _SupportChatState extends State<SupportChat> {
  final SupportController supportController =
  Get.find<SupportController>();

  final ScrollController _scrollController = ScrollController();

  @override
  void didUpdateWidget(covariant SupportChat oldWidget) {
    super.didUpdateWidget(oldWidget);
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 200), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Obx(() {
        if (supportController.isCardDetailsLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final value = supportController.supportCardDetailsModel.value;
        final messages = value?.data?.messages ?? [];

        return Column(
          children: [
            SizedBox(height: 40.h),

            /// ================= HEADER =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Order ${value?.data?.ticketNo ?? ""}",
                        style: AppTextStyle.style(
                          color: AppColors.textColor,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        value?.data?.category ?? "",
                        style: AppTextStyle.style(
                          color: AppColors.textColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  StatusBadge(status: value?.data?.status ?? ""),
                  SizedBox(width: 16.w),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(
                      AppImages.cross,
                      height: 20.h,
                      width: 20.w,
                    ),
                  )
                ],
              ),
            ),

            SizedBox(height: 16.h),
            Container(
              height: 1.h,
              width: double.infinity,
              color: const Color(0xffF2F2F2),
            ),

            /// ================= MESSAGE LIST =================
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(20),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  final message = messages[index];

                  return Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: message.isMine == true
                        ? MyMessageBubble(message: message)
                        : OtherMessageBubble(message: message),
                  );
                },
              ),
            ),
            SupportSendMessageWidget(),
          ],
        );
      }),
    );
  }
}
