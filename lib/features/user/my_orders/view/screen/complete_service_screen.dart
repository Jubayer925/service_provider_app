import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/message/controller/chat_controller.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/pending_service_details_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/progress_related_screens/pending_contractor_profile_info.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../../common/widgets/custom_network_image.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../order_progress/view/screen/order_progress_screen.dart';
import '../../../../user_type_controller/user_type_controller.dart';
import '../../controller/my_order_controller.dart';
import '../../controller/others_profile_controller.dart';
import '../widget/shimmer/pending_service_details_shimmer.dart';

class CompletedServiceDetailsScreen extends StatelessWidget {
  static const String routeName = "/completed_service_details";

  CompletedServiceDetailsScreen({super.key});

  final UserTypeController userTypeController = Get.find<UserTypeController>();
  final MyOrderController myOrderController = Get.find<MyOrderController>();
  final ChatController chatController = Get.find<ChatController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NormalAppBar(title: "Service Details".tr),
            Expanded(
              child: Obx(() {

                if (myOrderController.isServiceDetailsLoading.value == true) {
                  return PendingServiceDetailsShimmer();
                }

                final data = myOrderController.pendingServiceModel.value?.data;

                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        SizedBox(height: 16.h),

                        DetailsCard(
                          image: data?.orders?.attachments.toString() ?? "",
                          budget: data?.orders?.budget?.toString() ?? "",
                          category: data?.orders?.categoryName?.toString() ?? "",
                          services: data?.orders?.serviceName?.toString() ?? "",
                          timeline:
                          "${data?.orders?.timelineFrom ?? ""} - ${data?.orders?.timelineTo ?? ""}",
                          appPercentage: "03%",
                          status: "Completed".tr,
                          title: data?.orders?.description?.toString() ?? "",
                        ),

                        SizedBox(height: 24.h),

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
                              data?.orders?.finalPrice.toString() ?? "",
                              style: AppTextStyle.style(
                                color: AppColors.primaryColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          ],
                        ),

                        SizedBox(height: 8.h),

                        CustomContainer(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                "Service Completed With:".tr,
                                style: AppTextStyle.style(
                                  color: AppColors.textColor,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              SizedBox(height: 10.h),

                              CustomContainer(
                                child: Row(
                                  children: [
                                    ClipOval(
                                      child: CustomNetworkImage(
                                        imageUrl: data?.orders?.avatar
                                            ?.toString() ??
                                            "",
                                        height: 48.h,
                                        width: 48.w,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "${data?.orders?.firstName} ${data?.orders?.lastName}",
                                            style: AppTextStyle.style(
                                              color: AppColors.textColor,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          SizedBox(height: 2.h),
                                          Text(
                                            data?.orders?.email?.toString() ??
                                                "",
                                            style: AppTextStyle.style(
                                              color: AppColors.subtitleColor,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    GestureDetector(
                                      onTap: () {
                                        final OthersProfileController
                                        othersProfileController =
                                        Get.find<
                                            OthersProfileController>();

                                        Get.toNamed(
                                            PendingContractorProfileInfo
                                                .routeName);

                                        othersProfileController
                                            .getIdWiseProfileDetails(
                                            data?.orders?.userId
                                                ?.toString() ??
                                                "");
                                      },
                                      child: Text(
                                        "View Profile".tr,
                                        style: AppTextStyle.style(
                                          decoration:
                                          TextDecoration.underline,
                                          color: AppColors.primaryColor,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              /// REVIEW SECTION (SAFE VERSION)
                              if (data?.ratings != null &&
                                  data!.ratings!.isNotEmpty)
                                ...data.ratings!.map((rvw) {
                                  return Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [

                                      SizedBox(height: 16.h),

                                      Row(
                                        children: [
                                          Text(
                                            rvw.reviewerProfileType
                                                .toString() ==
                                                "contractor"
                                                ? "Contractor Review".tr
                                                : "Your Review".tr,
                                            style: AppTextStyle.style(
                                              color: AppColors.textColor,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Spacer(),
                                          SvgPicture.asset(
                                            AppImages.star,
                                            height: 14.h,
                                            width: 14.w,
                                          ),
                                          SizedBox(width: 4.w),
                                          Text(
                                            "(${rvw.rating?.toString() ?? ""})",
                                            style: AppTextStyle.style(
                                              color: AppColors.textColor,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: 2.h),

                                      Text(
                                        "${"Date:".tr} ${rvw.reviewTime ?? ""}",
                                        style: AppTextStyle.style(
                                          color: AppColors.textColor,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),

                                      SizedBox(height: 10.h),

                                      Text(
                                        "“${rvw.reviewMessage ?? ""}”",
                                        style: AppTextStyle.style(
                                          color: AppColors.subtitleColor,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  );
                                }),

                            ],
                          ),
                        ),

                        // review sent section
                        data!.ratingSentByMe == false
                            ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20.h),
                            Text(
                              "Send Your Review".tr,
                              style: AppTextStyle.style(
                                color: AppColors.textColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 10.h),

                            // ⭐ Star selection
                            Obx(() {
                              return Row(
                                children: List.generate(5, (index) {
                                  final selected = myOrderController.selectedRating.value > index;
                                  return GestureDetector(
                                    onTap: () {
                                      myOrderController.selectedRating.value = index + 1;
                                    },
                                    child: Icon(
                                      Icons.star,
                                      size: 30.h,
                                      color: selected ? CupertinoColors.systemYellow : Colors.grey,
                                    ),
                                  );
                                }),
                              );
                            }),

                            SizedBox(height: 10.h),

                            // ✏️ Textfield for review message
                            TextField(
                              controller: myOrderController.reviewMessageController,
                              decoration: InputDecoration(
                                hintText: "Write your review here...".tr,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                contentPadding:
                                EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                              ),
                              maxLines: 3,
                            ),

                            SizedBox(height: 16.h),

                            // ✅ Submit button
                            Obx( () {
                                return CustomElevatedButton(
                                  backgroundColor: Colors.green,
                                  onPressed: () async {
                                    if(kDebugMode) {
                                      print("Rating: ${myOrderController.selectedRating.value}");
                                      print("Message: ${myOrderController.reviewMessageController.text}");
                                      print("UserId: ${data.orders?.userId.toString()}");
                                      print("OrderId: ${data.orders?.id.toString()}");
                                    }

                                    final success = await myOrderController.sendReviewInfo(
                                        orderId: data.orders?.id.toString(),
                                        id: data.orders?.userId.toString(),
                                        reviewMessage: myOrderController.reviewMessageController.text.toString(),
                                        rating: myOrderController.selectedRating.value
                                    );

                                    if(success) {
                                      Get.snackbar("Success".tr, "Review Sent".tr);
                                      myOrderController.getServiceDetailsInfo(data.orders?.id?.toString() ??"");
                                    }

                                  },
                                  child: myOrderController.isReviewSending.value
                                      ? SizedBox(
                                    height: 20.h,
                                    width: 20.w,
                                    child: const CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                      : Text(
                                    "Submit Review".tr,
                                    style: AppTextStyle.style(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.whiteColor),
                                  ),
                                );
                              }
                            ),
                          ],
                        )
                            : SizedBox(),

                        SizedBox(height: 30.h),

                        CustomElevatedButton(
                          text: "View Order History".tr,
                          onPressed: () {

                            chatController.otherName.value = "${data.orders?.firstName} ${data.orders?.lastName}";
                            chatController.otherImage.value = data.orders?.avatar?.toString()??"";
                            chatController.conversationId.value = data.orders?.conversationId?.toString()??"";
                            chatController.receiverId.value = data.orders?.userId.toString()??"";
                            chatController.orderId.value = data.orders?.id.toString()??"";

                            chatController.initializeSocket( data.orders?.conversationId?.toString()??"", );
                            chatController.isDetailsLoading.value = true;
                            chatController.getConversationDetailsApi(data.orders?.conversationId?.toString());
                            Get.toNamed(OrderProgressScreen.routeName);
                          },
                        ),

                        SizedBox(height: 10.h),

                      ],
                    ),
                  ),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}