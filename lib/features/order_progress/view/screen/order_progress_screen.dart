import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/features/message/controller/chat_controller.dart';
import 'package:tapeit12/features/order_progress/controller/order_progress_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../message/view/widget/my_message_widget.dart';
import '../../../message/view/widget/others_message_widget.dart';
import '../../../message/view/widget/send_order_message.dart';
import '../../../user_type_controller/user_type_controller.dart';
import '../widget/completion_dialogue.dart';
import '../widget/order_progress_app_bar.dart';
import '../widget/progress_check_list.dart';
import '../widget/progress_expand_container.dart';
import '../widget/progress_profile_card.dart';

class OrderProgressScreen extends StatelessWidget {
  static const String routeName = "/order_progress_screen";
  OrderProgressScreen({super.key});

  final OrderProgressController controller = Get.put(OrderProgressController());
  final UserTypeController userTypeController = Get.find<UserTypeController>();
  final ChatController chatController = Get.find<ChatController>();

  String formatDate(DateTime? date) {
    if (date == null) return "";
    return DateFormat('yyyy-MM-dd').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          SizedBox(height: 40.h),

          OrderProgressAppBar(
            title: "Order Progress",
            orderId: "",
          ),

          SizedBox(height: 16.h),

          Container(
            height: 1.h,
            width: double.infinity,
            color: Color(0xffF2F2F2),
          ),

          ProgressExpandContainer(controller: controller),

          /// ✅ SAFE BLOCK (no direct [0] access anymore)
          Obx(() {
            final data =
                chatController.conversationDetailsModel.value?.data ?? [];
            final first = data.isNotEmpty ? data[0] : null;
            final status = first?.orderStatus?.toString() ?? "";

            return controller.isExpanded.value == true
                ? ProgressCheckListCard(status: status)
                : SizedBox();
          }),

          /// ✅ SAFE BLOCK (replaced all data?[0] with status)
          Obx(() {
            final data =
                chatController.conversationDetailsModel.value?.data ?? [];
            final first = data.isNotEmpty ? data[0] : null;
            final status = first?.orderStatus?.toString() ?? "";

            return controller.isExpanded.value == true
                ? SizedBox(
                    child: status == "work_in_progress"
                        ? SizedBox(
                            child:
                                userTypeController.userType.value.toString() ==
                                        "contractor"
                                    ? Column(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 20),
                                            child: CustomElevatedButton(
                                              onPressed: () {
                                                CompletionRequestDialog.show(
                                                    context, chatController);
                                              },
                                              text: "Send Completion Request",
                                              radius: 32.0,
                                            ),
                                          ),
                                          SizedBox(height: 10.h),
                                        ],
                                      )
                                    : SizedBox(),
                          )
                        : status == "request_completion"
                            ? Text(
                                "Completion Requested",
                                style: AppTextStyle.style(
                                  color: const Color(0xff186BAE),
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            : status == "revision_requested"
                                ? Text(
                                    "Revision Requested",
                                    style: AppTextStyle.style(
                                      color: const Color(0xffFF0004),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  )
                                : SizedBox(),
                  )
                : SizedBox();
          }),

          ProgressProfileCard(
            image: chatController.otherImage.value.toString(),
            name: chatController.otherName.value.toString(),
            onProfile: () {},
          ),

          Expanded(
            child: Padding(
              padding:
                  EdgeInsets.only(top: 10, left: 20, right: 20, bottom: 10),
              child: Obx(() {
                if (chatController.isDetailsLoading.value) {
                  return SizedBox(
                    height: 500.h,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final data =
                    chatController.conversationDetailsModel.value?.data ?? [];

                return ListView.builder(
                  reverse: true,
                  padding: EdgeInsets.zero,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item = data[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: item.isMine == true
                          ? MyMessageWidget(
                              name: "You",
                              message: item.content?.text?.toString(),
                              avatar: item.sender?.avatar?.toString() ?? "",
                              date: item.createdAtHuman.toString(),
                              type: item.type?.toString() ?? "",
                              imageUrl: item.content?.imageUrl.toString() ?? "",
                              description: item.content?.offer?.description
                                      ?.toString() ??
                                  "",
                              budget:
                                  item.content?.offer?.budget?.toString() ?? "",
                              category:
                                  item.content?.offer?.categoryName?.toString(),
                              timeline:
                                  "${formatDate(item.content?.offer?.timelineFrom)} - ${formatDate(item.content?.offer?.timelineTo)}",
                            )
                          : OthersMessageWidget(
                              name: item.sender?.name ?? "",
                              message: item.content?.text ?? "",
                              avatar: item.sender?.avatar ?? "",
                              date: item.createdAtHuman ?? "",
                              type: item.type ?? "",
                              imageUrl: item.content?.imageUrl ?? "",
                              description: item.content?.offer?.description
                                      ?.toString() ??
                                  "",
                              budget:
                                  item.content?.offer?.budget.toString() ?? "",
                              category: item.content?.offer?.categoryName
                                      ?.toString() ??
                                  "",
                              offerId:
                                  item.content?.offer?.offerId?.toString() ??
                                      "",
                              contractorId: item.sender?.id?.toString() ?? "",
                              timeline:
                                  "${formatDate(item.content?.offer?.timelineFrom)} - ${formatDate(item.content?.offer?.timelineFrom)}",
                              context: context,
                            ),
                    );
                  },
                );
              }),
            ),
          ),

          SendOrderMessageWidget(),
        ],
      ),
    );
  }
}
