import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/user/my_orders/controller/my_order_controller.dart';
import 'package:tapeit12/features/user/my_orders/view/screen/stripe/promote_stripe.dart';
import 'package:tapeit12/features/user/my_orders/view/widget/shimmer/order_list_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../../../common/button/custom_elevated_button.dart';
import '../../../../../../util/app_images/app_images.dart';
import '../../../../../../util/text_style/app_text_style.dart';

class PromoteRequestScreen extends StatelessWidget {
  static const routeName = '/PromoteRequestScreen';

   PromoteRequestScreen({super.key});

  final MyOrderController myOrderController = Get.find<MyOrderController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          NormalAppBar(title: "Promote Your Request".tr),
          Obx(() {

            if(myOrderController.isPromotedListLoading.value == true) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const OrderListShimmer(),
              );
            }

            final data = myOrderController.promotedPackagesModel.value?.data;
            return Expanded(child: SingleChildScrollView(
              child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h,),
                  Text(
                    "Get your post seen by more contractors and receive faster responses. Choose a promotion plan to highlight your request and get noticed".tr,
                    style: AppTextStyle.style(
                      color: AppColors.subtitleColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: data?.length??0,
                    itemBuilder: (context, index) {

                      final value = data?[index];
                      return Padding(
                        padding:  const EdgeInsets.only(top: 30),
                        child: CustomContainer(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                value?.name.toString()??"",
                                style: AppTextStyle.style(
                                  color: AppColors.textColor,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 6.h,),
                              Row(
                                children: [
                                  Text(
                                    "\$${value?.price?.toStringAsFixed(2) ?? "0.00"}",
                                    style: AppTextStyle.style(
                                      color: AppColors.textColor,
                                      fontSize: 24.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    " / ${value?.durationDays} day".tr,
                                    style: AppTextStyle.style(
                                      color: AppColors.textColor,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 16.h,),
                              Row(
                                children: [
                                  SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
                                  SizedBox(width: 8.w,),
                                  Expanded(
                                    child: Text(
                                      value?.description?.toString()??"",
                                      style: AppTextStyle.style(
                                        color: AppColors.subtitleColor,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20.h,),
                              CustomElevatedButton(
                                    child: Text(
                                      "Select Plan".tr,
                                      style: AppTextStyle.style(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.whiteColor),
                                    ),
                                      onPressed: () async {
                                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please Wait.....")));

                                      debugPrint("order id is =========== ${myOrderController.orderId.value}");
                                      debugPrint("package id is =========== ${value?.id}");

                                        final success = await myOrderController.promoteOrderInfo(
                                            orderId: myOrderController.orderId.value,
                                            packageId: value?.id?.toString()??""
                                        );

                                        if(success && context.mounted) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  AddStripeUrlLaunch(
                                                      link: myOrderController.promotionStripeUrl.value),
                                            ),
                                          );
                                        }

                                      },
                                  )
                            ],
                          ),
                        ),
                      ) ;
                    },
                  ),
                  SizedBox(height: 20.h,),
                  CustomContainer(
                    color: const Color(0xfff0fdf4),
                    borderColor: const Color(0xff38CF72).withValues(alpha: .16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Why promote your request?".tr,
                          style: AppTextStyle.style(
                            color: AppColors.textColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 6.h,),
                        Text(
                          "Promoted requests get up to 5x more views and 3x faster responses from qualified contractors. Stand out from the crowd and get your project started sooner.".tr,
                          style: AppTextStyle.style(
                            color: AppColors.subtitleColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),),
            ));
          }),


        ],
      )),
    );
  }
}
