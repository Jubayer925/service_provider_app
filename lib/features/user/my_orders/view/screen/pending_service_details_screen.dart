import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/order_progress/view/screen/order_progress_screen.dart';
import 'package:tapeit12/features/user/my_orders/controller/my_order_controller.dart';
import 'package:tapeit12/features/user/my_orders/controller/others_profile_controller.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/progress_related_screens/pending_contractor_profile_info.dart';
import 'package:tapeit12/features/user/my_orders/view/widget/shimmer/pending_service_details_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../message/controller/chat_controller.dart';
import '../../../../user_type_controller/user_type_controller.dart';
import '../widget/order_card.dart';


class PendingServiceDetailsScreen extends StatelessWidget {
  static const String routeName = "/pending_service_details";

   PendingServiceDetailsScreen({super.key});
  final UserTypeController userTypeController = Get.find<UserTypeController>();
  final MyOrderController myOrderController = Get.find<MyOrderController>();
  final ChatController chatController = Get.find<ChatController>();


  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NormalAppBar(title: "Service Details".tr),
          SizedBox(height: 16.h,),
            Expanded(child: Obx(() {
              if(myOrderController.isServiceDetailsLoading.value==true) {
                return PendingServiceDetailsShimmer();
              }

              final data = myOrderController.pendingServiceModel.value?.data;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DetailsCard(
                        image: data?.orders?.attachments.toString()??"",
                        budget: data?.orders?.budget?.toString()??"",
                        category: data?.orders?.categoryName?.toString()??"",
                        services: data?.orders?.serviceName?.toString()??"",
                        timeline: "${data?.orders?.timelineFrom??""} - ${data?.orders?.timelineTo??""}",
                        appPercentage: "03%",
                        status: "Pending".tr,
                        title: data?.orders?.description?.toString()??""
                    ),

                    SizedBox(height: 24.h,),
                    Text(
                      userTypeController.userType.value.toString() == "contractor"? "Client information".tr : "Contractor information".tr,
                      style: AppTextStyle.style(
                        color: AppColors.textColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8.h,),
                    CustomContainer(
                      child: Row(
                        children: [
                          ClipOval(
                            child: CustomNetworkImage(imageUrl: data?.orders?.avatar?.toString()??"", height: 48.h, width: 48.w,),
                          ),
                          SizedBox(width: 8.w,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${data?.orders?.firstName} ${data?.orders?.lastName}",
                                style: AppTextStyle.style(
                                  color: AppColors.textColor,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 2.h,),
                              Text(
                                data?.orders?.email?.toString()??"",
                                style: AppTextStyle.style(
                                  color: AppColors.subtitleColor,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              final OthersProfileController othersProfileController = Get.find<OthersProfileController>();
                              Get.toNamed(PendingContractorProfileInfo.routeName);
                              othersProfileController.getIdWiseProfileDetails(data?.orders?.userId?.toString()??"");
                            },
                            child: Text(
                              "View Profile".tr,
                              style: AppTextStyle.style(
                                decoration: TextDecoration.underline,
                                color: AppColors.primaryColor,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                        ],
                      ),
                    ),
                    SizedBox(height: 12.h,),
                    Row(
                      children: [
                        Text(
                          "Final cost: ".tr,
                          style: AppTextStyle.style(
                            color: AppColors.textColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          data?.orders?.finalPrice?.toString()??"",
                          style: AppTextStyle.style(
                            color: AppColors.primaryColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      ],
                    ),
                    Spacer(),
                    CustomElevatedButton(text: "View Order Progress".tr, onPressed: () {
                      print("conversation id is : ${data?.orders?.conversationId.toString()}");

                      if(data?.orders?.conversationId?.toString() == "null") {
                        //chatController.conversationDetailsModel.value?.data = [];

                        chatController.otherName.value = "${data?.orders?.firstName} ${data?.orders?.lastName}";
                        chatController.otherImage.value = data?.orders?.avatar?.toString()??"";
                        chatController.conversationId.value = "";
                        chatController.receiverId.value = data?.orders?.userId.toString()??"";
                        chatController.orderId.value = data?.orders?.id?.toString()??"";

                        //chatController.isDetailsLoading.value = true;
                        //chatController.getConversationDetailsApi(data?.orders?.conversationId?.toString());
                        //chatController.initializeSocket( data?.orders?.conversationId?.toString()??"", );
                        Get.toNamed(OrderProgressScreen.routeName);

                      } else {
                        //chatController.conversationDetailsModel.value?.data = [];

                        chatController.otherName.value = "${data?.orders?.firstName} ${data?.orders?.lastName}";
                        chatController.otherImage.value = data?.orders?.avatar?.toString()??"";
                        chatController.conversationId.value = data?.orders?.conversationId?.toString()??"";
                        chatController.receiverId.value = data?.orders?.userId.toString()??"";
                        chatController.orderId.value = data?.orders?.id?.toString()??"";

                        chatController.isDetailsLoading.value = true;
                        chatController.initializeSocket( data?.orders?.conversationId?.toString()??"", );
                        chatController.getConversationDetailsApi(data?.orders?.conversationId?.toString());
                        Get.toNamed(OrderProgressScreen.routeName);
                      }

                    }),
                    SizedBox(height: 10.h,)

                  ],
                ),
              );
            }),
            ),







        ],
      )),
    );
  }
}

class DetailsCard extends StatelessWidget {
  final dynamic image;
  final String title;
  final String budget;
  final String category;
  final String services;
  final String timeline;
  final String appPercentage;
  final String status;
  const DetailsCard({
    super.key,required this.image, required this.budget, required this.category, required this.services, required this.timeline, required this.appPercentage, required this.status, required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CustomNetworkImage(imageUrl: image, height: 164.h, width: double.infinity, fit: BoxFit.cover,),
        ),
        SizedBox(height: 12.h,),
        Text(
          title,
          style: AppTextStyle.style(
            color: AppColors.textColor,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h,),
        KeyValueString(
          ky: "Budget:".tr,
          value: budget,
          color: AppColors.primaryColor,
          fontSize: 14.0.sp,

        ),
        SizedBox(height: 4.h,),
        KeyValueString(
          ky: "Category:".tr,
          value: category,
          fontSize: 14.0.sp,
        ),
        SizedBox(height: 4.h,),
        KeyValueString(
          ky: "Services".tr,
          value: services,
          fontSize: 14.0.sp,
        ),
        SizedBox(height: 4.h,),
        KeyValueString(
          ky: "Timeline:".tr,
          value: timeline,
          fontSize: 14.0.sp,
        ),
        SizedBox(height: 4.h,),
        KeyValueString(
          ky: "App percentage:".tr,
          value: appPercentage,
          color: AppColors.primaryColor,
          fontSize: 14.0.sp,
        ),
        SizedBox(height: 4.h,),
        KeyValueString(
          ky: "Order Status:".tr,
          value: status,
          color: AppColors.primaryColor,
          fontSize: 14.0.sp,
        )
      ],
    );
  }
}
