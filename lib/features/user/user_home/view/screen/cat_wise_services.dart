import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/user/my_orders/view/widget/shimmer/order_list_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../../common/widgets/custom_network_image.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../controller/user_home_controller.dart';
import 'main_post_screen.dart';

class UserCatWiseServices extends StatelessWidget {
  static const routeName = '/user-cat-wise-services';

  UserCatWiseServices({super.key});

  final UserHomeController controller = Get.find<UserHomeController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            NormalAppBar(title: "Service".tr, onTap: () {
              // if (Get.isSnackbarOpen) {
              //   Get.closeCurrentSnackbar();
              // }
              Navigator.pop(context);
            },
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),
                      SizedBox(
                        child: Obx(() {
                          return controller.isServiceLoading.value == true? OrderListShimmer() :
                          ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: controller.serviceModel.value?.data.length??0,
                            itemBuilder: (context, index) {

                              final item = controller.serviceModel.value?.data[index];
                              return Padding(padding: EdgeInsets.only(bottom: 10), child: GestureDetector(
                                onTap: () {
                                  Get.toNamed(MainPostScreen.routeName);
                                  controller.serviceName.value = item?.name.toString()??"" ;
                                  controller.totalSpecialist.value = item?.contractorCount.toString()??"" ;
                                  controller.selectedServiceId.value = item?.id.toString()??"" ;
                                },
                                child: Container(
                                  height: 80.h,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xff58abdf).withValues(alpha: 0.2),
                                          //offset: const Offset(6, 6),
                                          blurRadius: 8,
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(12.r),
                                      border: Border.all(width: 1, color: Color(0xffDFE3E8))
                                  ),
                                  child: Padding(padding: EdgeInsets.all(16), child: Row(
                                    children: [
                                      Container(
                                        height: double.infinity,
                                        width: 48.w,
                                        decoration: BoxDecoration(
                                          color: Colors.transparent,
                                          borderRadius: BorderRadius.circular(12.r),
                                          //border: Border.all(width: 0, color: AppColors.primaryColor)
                                        ),
                                        child: Center(
                                          child: CustomNetworkImage(imageUrl: item?.logo.toString()??"", height: double.infinity, width: double.infinity, fit: BoxFit.cover, borderRadius: 12.r,),
                                        ),
                                      ),
                                      SizedBox(width: 8.w,),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                item?.name.toString() ??"",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: AppTextStyle.style(
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors.textColor),
                                              ),
                                            ),
                                            SizedBox(height: 4.h,),
                                            Text(
                                              "${item?.contractorCount.toString()??"0"} Specialist Available",
                                              style: AppTextStyle.style(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.subtitleColor),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),),
                                ),
                              ),);
                            },
                          ) ;
                      },)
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
}
