import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tapeit12/features/message/controller/chat_controller.dart';
import 'package:tapeit12/features/message/view/widget/my_message_widget.dart';
import 'package:tapeit12/features/message/view/widget/others_message_widget.dart';
import 'package:tapeit12/features/message/view/widget/send_message_widget.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../widget/inbox_app_bar.dart';

class InboxScreen extends StatelessWidget {
  static const routeName = '/inbox';

   InboxScreen({super.key});

   final ChatController controller = Get.find<ChatController>();

  String formatDate(DateTime? date) {
    if (date == null) return "";
    return DateFormat('yyyy-MM-dd').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Obx( () {

        if(controller.isDetailsLoading.value) {
          return SizedBox(height: 500.h, child: Center(child: CircularProgressIndicator(),),);
        }

          return Column(
            children: [
              InboxAppBar(img: controller.otherImage.value.toString(), name: controller.otherName.toString(),),
              Expanded(child: Padding(padding: EdgeInsets.all(20),
                child: ListView.builder(
                  reverse: true,
                  padding: EdgeInsets.zero,
                  itemCount: controller.conversationDetailsModel.value?.data?.length??0,
                  itemBuilder: (context, index) {

                    final item = controller.conversationDetailsModel.value?.data?[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: item?.sender?.id.toString() == controller.myId.toString() ? MyMessageWidget(
                        name: "You",
                        message: item?.content?.text?.toString(),
                        avatar: item?.sender?.avatar?.toString()??"",
                        date: item?.createdAtHuman.toString(),
                        type: item?.type?.toString()??"",
                        imageUrl: item?.content?.imageUrl.toString()??"",
                        description: item?.content?.offer?.description?.toString()??"",
                        budget: item?.content?.offer?.budget?.toString()??"",
                        category: item?.content?.offer?.categoryName?.toString(),
                        offerId: item?.content?.offer?.offerId?.toString()??"",
                        contractorId: item?.sender?.id?.toString()??"",
                        offerStatus: item?.content?.offer?.status?.toString(),
                        timeline: "${formatDate(item?.content?.offer?.timelineFrom)} - ${formatDate(item?.content?.offer?.timelineTo)}",
                      ) : OthersMessageWidget(
                        name: item?.sender?.name ?? "",
                        message: item?.content?.text ?? "",
                        avatar: item?.sender?.avatar ?? "",
                        date: item?.createdAtHuman ?? "",
                        type: item?.type ?? "",
                        imageUrl: item?.content?.imageUrl ?? "",
                        description: item?.content?.offer?.description?.toString() ?? "",
                        budget: item?.content?.offer?.budget.toString() ?? "",
                        category: item?.content?.offer?.categoryName?.toString() ?? "",
                        offerId: item?.content?.offer?.offerId?.toString()??"",
                        contractorId: item?.sender?.id?.toString()??"",
                        offerStatus: item?.content?.offer?.status?.toString(),
                        timeline: "${formatDate(item?.content?.offer?.timelineFrom)} - ${formatDate(item?.content?.offer?.timelineFrom)}", context: context,
                      ),
                    );
                  },
                ),
              )
              ),
              SendMessageWidget(),
            ],
          );
        }
      ),
    );
  }
}

