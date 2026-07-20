import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/user/my_orders/controller/my_order_controller.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/progress_related_screens/promote_request_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/widget/budget_user_card.dart';
import 'package:tapeit12/features/user/my_orders/view/widget/shimmer/bidding_screen_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';

import '../../../../../../util/text_style/app_text_style.dart';
import '../../widget/bids_users_card.dart';

class BiddingHistoryScreen extends StatelessWidget {
  static const routeName = "/BiddingHistoryScreen";

  BiddingHistoryScreen({super.key});

  final MyOrderController controller = Get.find<MyOrderController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Column(
        children: [
          NormalAppBar(title: "Bidding History".tr),
          Obx(() {
            return controller.isBidderListLoading.value == true ||
                    controller.isBudgetAcceptLoading.value == true
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: BiddingScreenShimmer(),
                  )
                : Expanded(
                    child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 16.h,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    controller.selectedBidTab.value = "bid";
                                  },
                                  child: Obx(() => Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                width: 1,
                                                color: controller.selectedBidTab
                                                            .value ==
                                                        "bid"
                                                    ? AppColors.primaryColor
                                                    : Color(0xffDFE3E8)),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            color: Colors.transparent),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: Column(
                                            children: [
                                              SvgPicture.asset(
                                                AppImages.bidLogo,
                                                height: 56.h,
                                                width: 56.w,
                                              ),
                                              SizedBox(
                                                height: 6.h,
                                              ),
                                              Text(
                                                "Total Bids".tr,
                                                style: AppTextStyle.style(
                                                  color: AppColors.textColor,
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              Text(
                                                controller.bidderListModel.value
                                                        ?.data?.length
                                                        .toString() ??
                                                    "0",
                                                style: AppTextStyle.style(
                                                  color: AppColors.primaryColor,
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )),
                                ),
                              ),
                              SizedBox(
                                width: 16.w,
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    controller.selectedBidTab.value = "budget";
                                  },
                                  child: Obx(() => Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                width: 1,
                                                color: controller.selectedBidTab
                                                            .value ==
                                                        "budget"
                                                    ? AppColors.primaryColor
                                                    : Color(0xffDFE3E8)),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            color: Colors.transparent),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: Column(
                                            children: [
                                              SvgPicture.asset(
                                                AppImages.budgetLogo,
                                                height: 56.h,
                                                width: 56.w,
                                              ),
                                              SizedBox(
                                                height: 6.h,
                                              ),
                                              Text(
                                                "Budget Accepted".tr,
                                                style: AppTextStyle.style(
                                                  color: AppColors.textColor,
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              Text(
                                                controller.budgetAcceptModel
                                                        .value?.data?.length
                                                        .toString() ??
                                                    "0",
                                                style: AppTextStyle.style(
                                                  color: AppColors.primaryColor,
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                          GestureDetector(
                            onTap: () {
                              controller.getPromotedList();
                              Get.toNamed(PromoteRequestScreen.routeName);
                            },
                            child: Text(
                              "Promote your request to reach more contractors!".tr,
                              style: AppTextStyle.style(
                                decoration: TextDecoration.underline,
                                color: AppColors.primaryColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 16.h,
                          ),
                          Obx(() {
                            final isBidTab =
                                controller.selectedBidTab.value == "bid";

                            final bidList =
                                controller.bidderListModel.value?.data ?? [];
                            final budgetList =
                                controller.budgetAcceptModel.value?.data ?? [];

                            final itemCount =
                                isBidTab ? bidList.length : budgetList.length;

                            if (itemCount == 0) {
                              return SizedBox(
                                height: 150,
                                child: Center(
                                  child: Text(
                                    "No data available".tr,
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                              );
                            }

                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: itemCount,
                              itemBuilder: (context, index) {
                                if (isBidTab) {
                                  final bid = bidList[index];

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: BidsUsers(
                                      bidId: bid.id?.toString()??"",
                                      id: bid.bidderId?.toString()??"",
                                      image: bid.avatar.toString(),
                                      name: "${bid.firstName} ${bid.lastName}",
                                      price: bid.bidAmount.toString(),
                                      time: formatBidTime(bid.bidTime.toString()),
                                      orderId: bid.orderId?.toString()??"",
                                    ),
                                  );
                                } else {
                                  final budget = budgetList[index];

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: BudgetUsers(
                                      bidId: budget.id?.toString()??"",
                                      id: budget.bidderId?.toString()??"",
                                      image: budget.avatar.toString(),
                                      name: "${budget.firstName} ${budget.lastName}",
                                      email: budget.email.toString(),
                                      time: formatBidTime(budget.bidTime.toString()),
                                      orderId: budget.orderId?.toString()??"",
                                      price: budget.bidAmount?.toString()??"",
                                    ),
                                  );
                                }
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ));
          }),
        ],
      )),
    );
  }
}



String formatBidTime(String apiTime) {
  final dateTime = DateTime.parse(apiTime).toLocal();
  return DateFormat('dd MMM, hh:mm a').format(dateTime);
}
