import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_service_details_controller.dart';
import 'package:tapeit12/features/contractor/home/view/screen/start_bidding_screen.dart';
import 'package:tapeit12/features/contractor/home/view/widget/accept_budget_dialogue.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../user/my_orders/controller/others_profile_controller.dart';
import '../../../../user/my_orders/view/screen/pending_service_details_screen.dart';
import '../../../../user/my_orders/view/screen/progress_related_screens/pending_contractor_profile_info.dart';
import '../../../../user/my_orders/view/widget/shimmer/pending_service_details_shimmer.dart';
import '../../../../user_type_controller/user_type_controller.dart';

class ContractorHomeServiceDetails extends StatelessWidget {
  static const String routeName = "/contractor_home_service_details";

   ContractorHomeServiceDetails({super.key});
  final UserTypeController userTypeController = Get.find<UserTypeController>();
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
              return Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20),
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
                            // onTap: () {
                            //   detailsController.getCustomerProfileInfo(data?.userId?.toString()??"");
                            //   Get.toNamed(CustomerProfileInfoScreen.routeName);
                            // },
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

                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        detailsController.getBidderList(detailsController.selectedOrderId.value.toString());
                        Get.toNamed(StartBiddingScreen.routeName);
                      },
                      child: CustomContainer(
                        height: 48.h,
                        padding: EdgeInsets.zero,
                        borderColor: Color(0xffDFE3E8),
                        borderRadius: 8,
                        child: Center(
                          child: Text(
                            "Start bidding".tr,
                            style: AppTextStyle.style(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textColor),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h,),
                    Obx(() {
                        return CustomElevatedButton(
                            child: detailsController.isAcceptLoading.value
                                ? SizedBox(
                              height: 20.h,
                              width: 20.w,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            ) :
                            Text(
                              "Accept Budget".tr,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyle.style(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.whiteColor
                              ),
                            ),
                            onPressed: () async {

                              final success = await detailsController.acceptBudgetInfo(detailsController.selectedOrderId.value.toString());
                              if(success) {
                                showDialog(
                                  context: context,
                                  builder: (context) => BudgetAcceptDialogue(
                                    onLogin: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to add".tr,), backgroundColor: Colors.redAccent.withValues(alpha: 0.90),));
                              }

                        });
                      }
                    ),
                    SizedBox(height: 10.h,)

                  ],
                ),
              );
            }
          ))



        ],
      )),
    );
  }
}