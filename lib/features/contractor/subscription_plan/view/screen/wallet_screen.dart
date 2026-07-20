import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/features/contractor/subscription_plan/controller/wallet_controller.dart';
import 'package:tapeit12/features/contractor/subscription_plan/view/widget/wallet_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';

import '../../../../../common/widgets/normal_app_bar.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../user/my_orders/view/screen/stripe/promote_stripe.dart';

class WalletScreen extends GetView<WalletController> {
  static const String routeName = '/subscription_plan_screen';
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            NormalAppBar(title: "Wallet".tr),
            Obx(() {
                return controller.isGetWalletLoading.value? const Padding(
                  padding: EdgeInsets.all(20),
                  child: WalletShimmer(),
                ) : Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 24.h),

                          // Balance Card
                          CustomContainer(
                            padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
                            color: AppColors.primaryColor,
                            child: Column(
                              children: [
                                Text(
                                  "Total Balance".tr,
                                  style: AppTextStyle.style(
                                    color: AppColors.whiteColor.withValues(alpha: 0.8),
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  "\$${controller.walletModel.value?.data?.balance?? 0}", // Dynamic balance will come here
                                  style: AppTextStyle.style(
                                    color: AppColors.whiteColor,
                                    fontSize: 36.sp,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 24.h),
                                CustomElevatedButton(
                                  onPressed: () {
                                    _showWithdrawDialog(context);
                                  },
                                  backgroundColor: AppColors.whiteColor,
                                  child: Text(
                                    "Withdraw".tr,
                                    style: AppTextStyle.style(
                                      color: AppColors.primaryColor,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 32.h),

                          Text(
                            "Quick Actions".tr,
                            style: AppTextStyle.style(
                              color: AppColors.textColor,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          SizedBox(height: 16.h),

                          // Action Buttons
                          Row(
                            children: [
                              Expanded(
                                child: _buildActionCard(
                                  title: "Dashboard".tr,
                                  icon: AppImages.home,
                                  onTap: () async {
                                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please Wait.....")));
                                    final success = await controller.getStripeDashboardUrl();
                                    if(success && context.mounted) {
                                      Get.to(() => AddStripeUrlLaunch(link: controller.stripeDashboardUrl.value));
                                    }
                                  },
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Expanded(
                                child: _buildActionCard(
                                  title: "Account Connect".tr,
                                  icon: AppImages.profile,
                                  onTap: () async {
                                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please Wait.....")));
                                    final success = await controller.connectAccount();
                                    if(success && context.mounted) {
                                      Get.to(() => AddStripeUrlLaunch(link: controller.stripeDashboardUrl.value));
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
            ),
          ],
        ),
      ),
    );
  }

  void _showWithdrawDialog(BuildContext context) {
    final TextEditingController amountController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          title: Text(
            "Withdraw Funds".tr,
            style: AppTextStyle.style(fontSize: 18.sp, fontWeight: FontWeight.w600),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Enter the amount you wish to withdraw to your connected bank account.".tr,
                style: AppTextStyle.style(fontSize: 14.sp, color: AppColors.subtitleColor),
              ),
              SizedBox(height: 20.h),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Amount (e.g. 50)".tr,
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel".tr, style: const TextStyle(color: Colors.red)),
            ),
            Obx(() => controller.isWithdrawLoading.value 
              ? const CircularProgressIndicator()
              : ElevatedButton(
                  onPressed: () async {
                    if (amountController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter an amount")));
                      return;
                    }
                    
                    final apiResponse = await controller.withdrawAmount(amountController.text.trim());
                    
                    if (context.mounted) {
                      if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
                         final responseData = apiResponse.response!.data;
                         if (responseData['status'] == true) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(responseData['message'] ?? 'Withdraw request submitted successfully')));
                            Navigator.pop(context);
                         } else {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(responseData['message'] ?? 'Failed to withdraw')));
                         }
                      } else {
                        // This handles the 400 error case or any other non-200 response
                        String errorMsg = "An error occurred";
                        if (apiResponse.response != null && apiResponse.response!.data != null) {
                           errorMsg = apiResponse.response!.data['message'] ?? errorMsg;
                        } else if (apiResponse.message != null) {
                           errorMsg = apiResponse.message.toString();
                        }
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg)));
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                  ),
                  child: Text("Confirm".tr, style: const TextStyle(color: Colors.white)),
                ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildActionCard({
    required String title,
    required String icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: CustomContainer(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(12.sp),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                icon,
                height: 24.h,
                width: 24.w,
                colorFilter: ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn),
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
