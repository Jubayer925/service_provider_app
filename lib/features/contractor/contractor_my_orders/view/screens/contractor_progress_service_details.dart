import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tapeit12/features/contractor/contractor_my_orders/view/widget/cancel_bid_dialogue.dart';
import 'package:tapeit12/features/contractor/contractor_my_orders/view/widget/edit_bid_dialogue.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_service_details_controller.dart';
import '../../../../../common/button/custom_elevated_button.dart';
import '../../../../../common/widgets/custom_container.dart';
import '../../../../../common/widgets/custom_network_image.dart';
import '../../../../../common/widgets/normal_app_bar.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../user/my_orders/controller/others_profile_controller.dart';
import '../../../../user/my_orders/view/screen/pending_service_details_screen.dart';
import '../../../../user/my_orders/view/screen/progress_related_screens/pending_contractor_profile_info.dart';
import '../../../../user/my_orders/view/widget/shimmer/pending_service_details_shimmer.dart';

class ContractorProgressServiceDetails extends StatelessWidget {
  static const String routeName = '/contractor_progress_service_details';
   ContractorProgressServiceDetails({super.key});

  final ContractorServiceDetailsController detailsController = Get.find<ContractorServiceDetailsController>();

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
              return SingleChildScrollView(
                child: Padding(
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
                                  data?.userId?.toString()??"",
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
                            "Your asking bid price: ".tr,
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
                      SizedBox(height: 50.h,),
                      GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => EditBidDialogueBox(
                            ),
                          );
                
                        },
                        child: CustomContainer(
                          height: 48.h,
                          borderRadius: 8,
                          padding: EdgeInsets.zero,
                          child: Center(
                            child:  Text(
                              "Edit bid".tr,
                              style: AppTextStyle.style(
                                color: AppColors.textColor,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h,),
                
                      CustomElevatedButton(
                          text: "Cancel your bid".tr,
                          onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => CancelBidDialogueBox(
                          ),
                        );
                
                      }),
                
                    ],
                  ),
                ),
              );
            }
          ))

        ],
      )),
    );
  }
}
