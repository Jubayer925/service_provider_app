import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/user_app_bar.dart';
import 'package:tapeit12/features/contractor/contractor_my_orders/view/screens/contractor_completed_details_screen.dart';
import 'package:tapeit12/features/contractor/contractor_my_orders/view/screens/contractor_pending_details_screen.dart';
import 'package:tapeit12/features/contractor/contractor_my_orders/view/screens/contractor_progress_service_details.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_service_details_controller.dart';
import 'package:tapeit12/features/message/view/widget/baner_of_message.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/complete_service_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/pending_service_details_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/progress_related_screens/bidding_history_screen.dart';
import 'package:tapeit12/features/user/my_orders/view/widget/shimmer/order_list_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import 'package:tapeit12/util/text_style/app_text_style.dart';
import '../../../../user_type_controller/user_type_controller.dart';
import '../../../drawer/drawer_screen.dart';
import '../../controller/my_order_controller.dart';
import '../widget/order_card.dart';

class MyOrderScreen extends StatefulWidget {
  static const routeName = '/myOrderScreen';

  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  final MyOrderController controller = Get.find<MyOrderController>();

  final UserTypeController userTypeController = Get.find<UserTypeController>();
  final ContractorServiceDetailsController contractorServiceDetailsController = Get.find<ContractorServiceDetailsController>();


  @override
  void initState() {
    // TODO: implement initState
    if (userTypeController.userType.value == "contractor") {
      controller.selectedTab.value = 0;
      controller.getContractorOrdersInfo("", "", "in_progress");
    } else {
      controller.selectedTab.value = 0;
      controller.getUserOrderList("in_progress");
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      drawer: UserCustomDrawer(),
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            UserAppBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      BanerOfMessage(
                          title: "Manage Your Orders".tr,
                          subTitle: "Stay updated with the progress of your\nposted services.".tr
                      ),
                      SizedBox(height: 16.h),
                      Obx(() {
                        return Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // In Progress
                                tabItem(
                                  label: "In Progress".tr,
                                  icon: AppImages.inProgress,
                                  isSelected: controller.selectedTab.value == 0,
                                  onTap: () {
                                    controller.selectedTab.value = 0;
                                    if (userTypeController.userType.value == "contractor") {
                                      controller.getContractorOrdersInfo("", "", "in_progress");
                                    } else {
                                      controller.getUserOrderList("in_progress");
                                    }

                                  },
                                  fillIcon: AppImages.inProgressFill
                                ),

                                // Pending
                                tabItem(
                                  label: "Pending".tr,
                                  icon: AppImages.pending,
                                  isSelected: controller.selectedTab.value == 1,
                                    onTap: () {
                                      controller.selectedTab.value = 1;
                                      if (userTypeController.userType.value == "contractor") {
                                        controller.getContractorOrdersInfo("", "", "pending");
                                      } else {
                                        controller.getUserOrderList("pending");
                                      }
                                    },
                                    fillIcon: AppImages.pendingFill
                                ),

                                // Complete
                                tabItem(
                                  label: "Complete".tr,
                                  icon: AppImages.completed,
                                  isSelected: controller.selectedTab.value == 2,
                                    onTap: () {
                                      controller.selectedTab.value = 2;
                                      if (userTypeController.userType.value == "contractor") {
                                        controller.getContractorOrdersInfo("", "", "completed");
                                      } else {
                                        controller.getUserOrderList("completed");
                                      }
                                    },
                                    fillIcon: AppImages.completedFill
                                ),
                              ],
                            ),

                            SizedBox(height: 8.h),

                            // Tab indicator line
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                indicator(controller.selectedTab.value == 0),
                                indicator(controller.selectedTab.value == 1),
                                indicator(controller.selectedTab.value == 2),
                              ],
                            ),
                          ],
                        );
                      }),
                      SizedBox(height: 16.h),
                  Obx(() {
                    if (controller.isOrderGetLoading.value) {
                      return const OrderListShimmer();
                    }

                    final orders = controller.ordersModel.value?.data ?? [];

                    if (orders.isEmpty) {
                      return SizedBox(
                        height: 200.h,
                        child:  Center(
                          child: Text(
                            "No order available".tr,
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        final value = orders[index];

                        return OrderCard(
                          onClick: () {
                            if (userTypeController.userType.value == "contractor") {
                              contractorServiceDetailsController.selectedOrderId.value = value.id?.toString()??"";
                              contractorServiceDetailsController.getServiceDetailsInfo(value.id?.toString()??"");
                              if(controller.selectedTab.value==0) {
                                Get.toNamed(ContractorProgressServiceDetails.routeName);
                              } else if(controller.selectedTab.value == 1) {
                                Get.toNamed(ContractorPendingServiceDetailsScreen.routeName);
                                controller.getServiceDetailsInfo(value.id.toString());
                              } else {
                                Get.toNamed(ContractorCompletedServiceDetailsScreen.routeName);
                                controller.getServiceDetailsInfo(value.id.toString());
                              }

                              // controller.selectedTab.value == 0
                              //     ? Get.toNamed(ContractorProgressServiceDetails.routeName)
                              //     : controller.selectedTab.value == 1
                              //     ? Get.toNamed(PendingServiceDetailsScreen.routeName)
                              //     : Get.toNamed(CompletedServiceDetailsScreen.routeName);
                            } else {
                              if(controller.selectedTab.value == 0) {
                                controller.orderId.value = value.id?.toString()??"";
                                print("order it set done id is ==========: ${controller.orderId.value}");

                                controller.getBidderList(value.id.toString());
                                controller.getBudgetListInfo(value.id.toString());
                                Get.toNamed(BiddingHistoryScreen.routeName);
                              } else if(controller.selectedTab.value == 1) {
                                Get.toNamed(PendingServiceDetailsScreen.routeName);
                                controller.getServiceDetailsInfo(value.id.toString());

                              } else {
                                Get.toNamed(CompletedServiceDetailsScreen.routeName);
                                controller.getServiceDetailsInfo(value.id.toString());
                              }

                              // controller.selectedTab.value == 0
                              //     ? Get.toNamed(BiddingHistoryScreen.routeName)
                              //     : controller.selectedTab.value == 1
                              //     ? Get.toNamed(PendingServiceDetailsScreen.routeName)
                              //     : Get.toNamed(CompletedServiceDetailsScreen.routeName);
                            }
                          },
                          image: value.attachments ?? "",
                          budget: value.budget?.toString() ?? "",
                          title: value.description ?? "",
                          category: value.categoryName ?? "",
                          services: value.serviceName ?? "",
                          timeline: "${value.timelineFrom} – ${value.timelineTo}",
                        );
                      },
                    );
                  }),


                  ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}






Widget tabItem({
  required String label,
  required String icon,
  required String fillIcon,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Row(
      children: [
        Text(
          label,
          style: AppTextStyle.style(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: isSelected ? AppColors.primaryColor : Color(0xff8A8A8A),
          ),
        ),
        SizedBox(width: 6.w),
        SvgPicture.asset(
          isSelected ? fillIcon : icon,
          height: 14.h,
          width: 14.w,
        ),
      ],
    ),
  );
}

Widget indicator(bool active) {
  return Expanded(
    child: Container(
      height: 2.h,
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      color: active ? AppColors.primaryColor : Colors.transparent,
    ),
  );
}
