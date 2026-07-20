import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/features/auth/controller/otp_verification_controller.dart';
import 'package:tapeit12/features/auth/view/screens/login_forgot/login_screen.dart';
import '../../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../controller/new_pass_controller.dart';
import '../../widget/reset_success_dialogue.dart';


class NewPasswordScreen extends StatelessWidget {
  static const String routeName = '/new_password_screen';
  NewPasswordScreen({super.key});

  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  final OtpVerificationController otpVerificationController = Get.find<OtpVerificationController>();
  final NewPassController controller = Get.put(NewPassController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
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
              "New Password".tr,
              style: AppTextStyle.style(
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textColor,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              "Create a new password to continue".tr,
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff595C53),
              ),
            ),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Password".tr,
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
              ],
            ),
            SizedBox(height: 8.h,),
            Obx(() => CustomTextField(
              hintText: "Enter new password".tr,
              controller: passwordController,
              height: 52.h,
              isPassword: true,
              obscureText: controller.isPasswordHidden.value,
              toggleVisibility: controller.togglePasswordVisibility,
            ),),
            SizedBox(height: 16.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "Confirm Password".tr,
                  style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
              ],
            ),
            SizedBox(height: 8.h,),
            Obx(() => CustomTextField(
              hintText: "Enter your confirm password".tr,
              controller: confirmController,
              height: 52.h,
              isPassword: true,
              obscureText: controller.isConfirmHidden.value,
              toggleVisibility: controller.toggleConfirmPasswordVisibility,
            ),),
            SizedBox(height: 32.h,),
            CustomElevatedButton(text: "Continue".tr, onPressed: () async {

              final success = await otpVerificationController.resetPassInfo(
                  otpVerificationController.email.value.toString(),
                  passwordController.text.toString(),
                  confirmController.text.toString()
              );

              if(success) {
                showDialog(
                  context: context,
                  builder: (context) => ReSetSuccessDialogue(
                    onLogin: () {
                      Get.toNamed(LoginScreen.routeName);
                    },
                  ),
                );
              }
            })
          ],
        ),
      )),
    );
  }
}
