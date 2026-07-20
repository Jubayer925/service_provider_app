import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../controller/otp_verification_controller.dart';



class OtpVerificationScreen extends StatelessWidget {
  static const String routeName = '/otp_verification_screen';
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OtpVerificationController controller = Get.find<OtpVerificationController>();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: SvgPicture.asset(
                      AppImages.authBackIcon,
                      height: 32.h,
                      width: 32.w,
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Text(
                    "OTP Verification".tr,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.style(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "${"To ensure the safety and reliability of our community, please enter the 4-digit OTP sent to".tr} ${controller.email.value}",
                    style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 34.h),
                  OtpTextField(
                    contentPadding: const EdgeInsets.all(25),
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    enabled: true,
                    numberOfFields: 4,
                    fieldWidth: 71.92.w,
                    fieldHeight: 71.92.h,
                    borderRadius: BorderRadius.circular(7.38.r),
                    showFieldAsBox: true,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    filled: true,
                    fillColor: AppColors.whiteColor,
                    borderWidth: 1.0.w,
                    enabledBorderColor: const Color(0xffDFDFDF),
                    borderColor: Colors.black,
                    focusedBorderColor: Colors.black,
                    textStyle: AppTextStyle.style(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                    onCodeChanged: controller.updateOtp,
                    onSubmit: controller.updateOtp,
                  ),
                  SizedBox(height: 18.h),
                  Obx(
                        () => Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            InkWell(
                              onTap: controller.canResend.value
                                  ? controller.resendCode
                                  : null,
                              child: Text(
                                'Resend Code'.tr,
                                style: AppTextStyle.style(
                                  color: controller.canResend.value
                                      ? AppColors.c25221F
                                      : Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            if (!controller.canResend.value)
                              Text(
                                'In ${controller.start.value} second${controller.start.value != 1 ? 's' : ''}',
                                style: AppTextStyle.style(
                                  color: AppColors.c25221F,
                                  fontSize: 14,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 32.h),
                  CustomElevatedButton(text: "Verify".tr, onPressed: () {
                    if(controller.otpCode.value.isNotEmpty) {
                      controller.forgotOtpVerifyInfo(controller.email.value.toString(), controller.otpCode.value.toString());
                    }
                  }),
                ],
              ),
            ),
          ),
          Obx(
                () => controller.isLoading.value
                ? Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withValues(alpha: 0.4),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor:
                  AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            )
                : const SizedBox(),
          ),
        ],
      ),
    );
  }
}
