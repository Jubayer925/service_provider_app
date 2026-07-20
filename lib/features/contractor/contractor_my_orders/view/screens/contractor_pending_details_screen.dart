import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/order_progress/view/screen/order_progress_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/widget/shimmer/pending_service_details_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../message/controller/chat_controller.dart';
import '../../../../user/my_orders/controller/others_profile_controller.dart';
import '../../../../user/my_orders/view/screen/progress_related_screens/pending_contractor_profile_info.dart';
import '../../../../user/my_orders/view/widget/order_card.dart';
import '../../../home/controller/contractor_service_details_controller.dart';


class ContractorPendingServiceDetailsScreen extends StatelessWidget {
  static const String routeName = "/contractor_pending_service_details";

  ContractorPendingServiceDetailsScreen({super.key});
  final ContractorServiceDetailsController detailsController = Get.find<ContractorServiceDetailsController>();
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
            if(detailsController.isServiceDetailsLoading.value==true) {
              return PendingServiceDetailsShimmer();
            }

            final data = detailsController.serviceDetailsModel.value?.data?.orders;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DetailsCard(
                      image: data?.attachments?.toString()??"",
                      budget: "\$${data?.budget?.toString()}",
                      category: data?.categoryName?.toString()??"",
                      services: data?.serviceName?.toString()??"",
                      timeline: "${data?.timelineFrom.toString()??""} - ${data?.timelineTo.toString()??""}",
                      appPercentage: "03%",
                      status: data?.status?.toString() == "in_progress"? "In Progress".tr : "Pending".tr,
                      title: data?.description?.toString()??""
                  ),

                  SizedBox(height: 24.h,),
                  Text(
                     "Client information".tr,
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
                          child: CustomNetworkImage(imageUrl:  data?.avatar?.toString()??"", height: 48.h, width: 48.w,),
                        ),
                        SizedBox(width: 8.w,),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${data?.firstName?.toString()} ${data?.lastName?.toString()}",
                              style: AppTextStyle.style(
                                color: AppColors.textColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 2.h,),
                            Text(
                              data?.email?.toString()??"",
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
                            othersProfileController.getIdWiseProfileDetails(data?.userId?.toString()??"");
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
                        data?.askingBid?.toString()??"",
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
                    print("conversation id is : ${data?.conversationId.toString()}");

                    if(data?.conversationId?.toString() == "null") {
                      chatController.conversationDetailsModel.value?.data = [];
                      //print(chatController.conversationDetailsModel.value?.data.toString());

                      chatController.otherName.value = "${data?.firstName} ${data?.lastName}";
                      chatController.otherImage.value = data?.avatar?.toString()??"";
                      chatController.conversationId.value = "";
                      chatController.receiverId.value = data?.userId.toString()??"";
                      chatController.orderId.value = data?.id.toString()??"";

                      //chatController.isDetailsLoading.value = true;
                      //chatController.getConversationDetailsApi(data?.orders?.conversationId?.toString());
                      //chatController.initializeSocket( data?.orders?.conversationId?.toString()??"", );
                      Get.toNamed(OrderProgressScreen.routeName);

                    } else {
                      chatController.conversationDetailsModel.value?.data = [];

                      chatController.otherName.value = "${data?.firstName} ${data?.lastName}";
                      chatController.otherImage.value = data?.avatar?.toString()??"";
                      chatController.conversationId.value = data?.conversationId?.toString()??"";
                      chatController.receiverId.value = data?.userId.toString()??"";
                      chatController.orderId.value = data?.id.toString()??"";

                      chatController.initializeSocket( data?.conversationId?.toString()??"", );
                      chatController.isDetailsLoading.value = true;
                      chatController.getConversationDetailsApi(data?.conversationId?.toString());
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
