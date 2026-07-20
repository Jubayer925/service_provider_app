import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/common/widgets/user_app_bar.dart';
import 'package:tapeit12/features/message/controller/chat_controller.dart';
import 'package:tapeit12/features/message/view/screen/inbox_screen.dart';
import 'package:tapeit12/features/message/view/widget/baner_of_message.dart';
import 'package:tapeit12/features/user/my_orders/view/widget/shimmer/order_list_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';

import '../../../../util/text_style/app_text_style.dart';
import '../../../user/drawer/drawer_screen.dart';
import '../../../user_type_controller/user_type_controller.dart';

class MessageListScreen extends StatefulWidget {
  static const routeName = '/message-list';

   const MessageListScreen({super.key});

  @override
  State<MessageListScreen> createState() => _MessageListScreenState();
}

class _MessageListScreenState extends State<MessageListScreen> {
  final ChatController chatController = Get.find<ChatController>();
  final UserTypeController userTypeController = Get.find<UserTypeController>();

  @override
  void initState() {
    // TODO: implement initState
    chatController.getConversationListInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: UserCustomDrawer(),
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          UserAppBar(),
          Expanded(child: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20),
              child: Obx(() {

                if(chatController.isConversationListLoading.value) {
                  return OrderListShimmer();
                }

                  return Column(
                  children: [
                    SizedBox(height: 16.h,),
                    BanerOfMessage(title: "Chat with provider", subTitle: "You can directly align with your provider\nthrough message."),
                    SizedBox(height: 32.h,),
                    CustomTextField(
                      leftIcon: SvgPicture.asset(AppImages.searchNormal, height: 18.h, width: 18.w,),
                      hintText: "Search..",
                    ),
                    SizedBox(height: 16.h,),
                    Container(height: 1.h, color: Color(0xffF3F3F3), width: double.infinity,),
                    SizedBox(height: 16.h,),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: chatController.conversationListModel.value?.data?.length??0,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {

                        final value = chatController.conversationListModel.value?.data?[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: GestureDetector(
                            onTap: () {
                              chatController.otherName.value = value?.participant?.name?.toString()??"";
                              chatController.otherImage.value = value?.participant?.avatar?.toString()??"";
                              chatController.conversationId.value = value?.conversationId.toString()??"";
                              chatController.receiverId.value = value?.participant?.id?.toString()??"";

                              chatController.isDetailsLoading.value = true;
                              chatController.getConversationDetailsApi(value?.conversationId?.toString());
                              chatController.initializeSocket( chatController.conversationId.value, );
                              Get.toNamed(InboxScreen.routeName);
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Stack(
                                      children: [
                                        ClipOval(
                                          child: CustomNetworkImage(imageUrl:  value?.participant?.avatar.toString()??"", height: 52.h, width: 52.w, fit: BoxFit.cover,),
                                        ),
                                        Positioned(
                                            bottom: 2,
                                            right: 0,
                                            child: Container(
                                          height: 12.h, width: 12.w,
                                          decoration: BoxDecoration(
                                            color: Color(0xff04B885),
                                            borderRadius: BorderRadius.circular(6.r)
                                          ),
                                        ))
                                      ],
                                    ),
                                    SizedBox(width: 8.w,),
                                    Expanded(child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              value?.participant?.name.toString()??"",
                                              style: AppTextStyle.style(
                                                color: Color(0xff262626),
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              value?.lastMessage?.createdAt.toString()??"",
                                              style: AppTextStyle.style(
                                                color: Color(0xff262626),
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 4.h,),
                                        Text(
                                          value?.lastMessage?.preview.toString()??"",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTextStyle.style(
                                            color: Color(0xff262626),
                                            fontSize: 12.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        SizedBox(height: 10.h,),
                                        Container(height: 0.6.h, color: Color(0xffF3F3F3), width: double.infinity,),
                                      ],
                                    ))
                                  ],
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    )
                  ],
                              );
                }
              ),),
          ))
        ],
      )),
    );
  }
}
