import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/features/auth/controller/otp_verification_controller.dart';
import '../../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';


class ForgotPassScreen extends StatelessWidget {
  static const String routeName = '/forgot_pass_screen';
  ForgotPassScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final OtpVerificationController otpVerificationController = Get.find<OtpVerificationController>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h,),
              GestureDetector(
                onTap: () => Get.back(),
                child: SvgPicture.asset(
                  AppImages.authBackIcon,
                  height: 32.h,
                  width: 32.w,
                ),
              ),
              SizedBox(height: 24.h,),
              Text(
                "Forgot Password".tr,
                style: AppTextStyle.style(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textColor,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                "Enter your email to reset your password and get back to making change".tr,
                style: AppTextStyle.style(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff595C53),
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Email address".tr,
                    style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor),
                  ),
                ],
              ),
              SizedBox(height: 8.h,),
              CustomTextField(
                hintText: "Enter your email address".tr,
                controller: emailController,
                leftIcon: SvgPicture.asset(
                  AppImages.fieldMail,
                  height: 20.h,
                  width: 20.w,
                ),
                height: 52.h,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter an email".tr;
                  } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                      .hasMatch(value)) {
                    return "Please enter a valid email".tr;
                  }
                  return null;
                },
              ),

              SizedBox(height: 32.h,),
              CustomElevatedButton(text: "Confirm".tr, onPressed: () {
                if(_formKey.currentState!.validate()) {
                  otpVerificationController.email.value = emailController.text.toString();

                  otpVerificationController.forgotPassInfo(otpVerificationController.email.value);
                }
              })
            ],
          ),
        ),
      )),
    );
  }
}
