// features/contractor/home/view/screen/contractor_home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_home_controller.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_service_details_controller.dart';
import 'package:tapeit12/features/contractor/home/view/screen/contractor_hom_service_details.dart';
import 'package:tapeit12/features/contractor/home/view/widget/browse_now_card.dart';
import 'package:tapeit12/features/contractor/home/view/widget/featured_card.dart';
import 'package:tapeit12/features/contractor/home/view/widget/shimmer/suggest_shimmer.dart';
import '../../../../../common/widgets/user_app_bar.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../user/drawer/drawer_screen.dart';
import '../../../../user/my_orders/view/widget/order_card.dart';
import '../../controller/auto_scroll_controller.dart';

class ContractorHomeScreen extends StatelessWidget {
  static const String routeName = "/contractor_home_screen";

  ContractorHomeScreen({super.key});

  final ContractorHomeController homeController = Get.find<ContractorHomeController>();
  final PageViewController pageController = Get.put(PageViewController());
  final ContractorServiceDetailsController serviceDetailsController = Get.find<ContractorServiceDetailsController>();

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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),
                      const BrowseNowCard(),
                      SizedBox(height: 20.h),
                      Text(
                        "Featured Order Post".tr,
                        style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textColor,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Obx(() {

                        if(homeController.isFeaturedLoading.value) {
                          return ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 1,
                            itemBuilder: (context, index) {
                              return const SuggestedShimmer();
                            },
                          );
                        }

                        final featured = homeController.featuredOrderModel.value?.data;
                        if((featured?.length??0) == 0) {
                          return SizedBox(
                            height: 50.h,
                            width: double.infinity,
                            child: Center(
                              child: Text(
                                  "No Featured Service Available".tr,
                                  style: AppTextStyle.style(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textColor,
                                  ),)
                            )
                          );
                        }
                          return SizedBox(
                            height: 140.h,
                            width: double.infinity,
                            child: Column(
                              children: [
                                Expanded(
                                  child: PageView.builder(
                                    controller: pageController.pageController,
                                    itemCount: featured?.length??0,
                                    onPageChanged: pageController.onPageChanged,
                                    itemBuilder: (context, index) {
                                      final value = featured?[index];
                                      return FeaturedCard(
                                        onClick: () {
                                          Get.toNamed(ContractorHomeServiceDetails.routeName);
                                        },
                                        wid: double.infinity,
                                        budget: "\$${value?.budget?.toString()??""}",
                                        title: value?.description?.toString()??"",
                                        category: value?.categoryName?.toString()??"",
                                        services: value?.serviceName?.toString()??"",
                                        timeline: "${value?.timelineFrom.toString()??""} – ${value?.timelineTo.toString()??""}",
                                        image: value?.attachments?.toString()??"",
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(
                                    featured?.length??0,
                                        (index) => Container(
                                      width: 6.w,
                                      height: 6.h,
                                      margin: EdgeInsets.symmetric(horizontal: 2.w),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: pageController.currentPage.value == index
                                            ? AppColors.primaryColor
                                            : Colors.grey.shade300,
                                      ),
                                    ),
                                  ).take(10).toList(),
                                ),
                              ],
                            ),
                          );
                        }
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        "Suggested service that you can provide".tr,
                        style: AppTextStyle.style(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textColor,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Obx(() {
                          return homeController.isSuggestLoading.value == true? ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 4,
                            itemBuilder: (context, index) {
                              return const SuggestedShimmer();
                            },
                          )
                              :
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: homeController.suggestedOrderModel.value?.data?.length??0,
                            itemBuilder: (context, index) {

                              final value = homeController.suggestedOrderModel.value?.data?[index];
                              return OrderCard(
                                onClick: () {
                                  serviceDetailsController.selectedOrderId.value = value?.id?.toString()??"";
                                  serviceDetailsController.getServiceDetailsInfo(value?.id?.toString()??"");
                                  Get.toNamed(ContractorHomeServiceDetails.routeName);
                                },
                                budget: "\$${value?.budget?.toString()??""}",
                                title: value?.description?.toString()??"",
                                category: value?.categoryName?.toString()??"",
                                services: value?.serviceName?.toString()??"",
                                timeline: "${value?.timelineFrom.toString()??""} - ${value?.timelineTo.toString()??""}",
                                image: value?.attachments.toString()??"",
                              );
                            },
                          );
                        }
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildFeaturedOrdersWithPageView() {
  //   return SizedBox(
  //     height: 140.h,
  //     width: double.infinity,
  //     child: Column(
  //       children: [
  //         Expanded(
  //           child: PageView.builder(
  //             controller: pageController.pageController,
  //             itemCount: pageController.itemCount,
  //             onPageChanged: pageController.onPageChanged,
  //             itemBuilder: (context, index) {
  //               return FeaturedCard(
  //                 onClick: () {
  //                   Get.toNamed(ContractorHomeServiceDetails.routeName);
  //                 },
  //                 wid: double.infinity,
  //                 budget: "\$560",
  //                 title: "I need a cleaner for my rent house in Toronto",
  //                 category: "Cleaning",
  //                 services: "House cleaning",
  //                 timeline: "24/12/2025 – 24/12/2025",
  //               );
  //             },
  //           ),
  //         ),
  //         SizedBox(height: 8.h),
  //         Obx(() => Row(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: List.generate(
  //             pageController.itemCount,
  //                 (index) => Container(
  //               width: 6.w,
  //               height: 6.h,
  //               margin: EdgeInsets.symmetric(horizontal: 2.w),
  //               decoration: BoxDecoration(
  //                 shape: BoxShape.circle,
  //                 color: pageController.currentPage.value == index
  //                     ? AppColors.primaryColor
  //                     : Colors.grey.shade300,
  //               ),
  //             ),
  //           ).take(10).toList(),
  //         )),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildSuggestedServices() {
  //   return ListView.builder(
  //     physics: const NeverScrollableScrollPhysics(),
  //     shrinkWrap: true,
  //     itemCount: 6,
  //     itemBuilder: (context, index) {
  //       return OrderCard(
  //         onClick: () {
  //           Get.toNamed(ContractorHomeServiceDetails.routeName);
  //         },
  //         budget: "\$560",
  //         title: "I need a cleaner for my rent house in Toronto",
  //         category: "Cleaning",
  //         services: "House cleaning",
  //         timeline: "24/12/2025 – 24/12/2025",
  //       );
  //     },
  //   );
  // }
}