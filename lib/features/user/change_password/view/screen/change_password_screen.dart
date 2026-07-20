import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../controller/user_change_pass_controller.dart';

class UserChangePasswordScreen extends StatelessWidget {
  static const routeName = "/userChangePassword";

  UserChangePasswordScreen({super.key});

  final UserChangePassController controller =
  Get.find<UserChangePassController>();

  final TextEditingController currentController = TextEditingController();
  final TextEditingController newController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            NormalAppBar(title: "Change Password".tr),
            SizedBox(height: 20.h),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Secure Your Account'.tr,
                          style: AppTextStyle.style(
                            color: AppColors.textColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'Protect your account by updating your password. Enter your current password and set a new one to keep your account safe.'.tr,
                          style: AppTextStyle.style(
                            color: Color(0xff637381),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 20.h),

                        /// Current Password
                        Text(
                          "Current Password".tr,
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Obx(
                              () => CustomTextField(
                            hintText: "Enter Current password".tr,
                            controller: currentController,
                            height: 52.h,
                            isPassword: true,
                            obscureText: controller.isCurrentHidden.value,
                            toggleVisibility:
                            controller.toggleCurrentVisibility,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Current password is required".tr;
                              }
                              return null;
                            },
                          ),
                        ),

                        SizedBox(height: 16.h),

                        /// New Password
                        Text(
                          "New Password".tr,
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Obx(
                              () => CustomTextField(
                            hintText: "Enter your New password".tr,
                            controller: newController,
                            height: 52.h,
                            isPassword: true,
                            obscureText: controller.isNewHidden.value,
                            toggleVisibility:
                            controller.toggleNewVisibility,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "New password is required".tr;
                              }
                              if (value.length < 6) {
                                return "Password must be at least 6 characters".tr;
                              }
                              return null;
                            },
                          ),
                        ),

                        SizedBox(height: 16.h),

                        /// Confirm Password
                        Text(
                          "Confirm Password".tr,
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Obx(
                              () => CustomTextField(
                            hintText: "Enter your Confirm password".tr,
                            controller: confirmController,
                            height: 52.h,
                            isPassword: true,
                            obscureText:
                            controller.isConfirmHidden.value,
                            toggleVisibility:
                            controller.toggleConfirmVisibility,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Confirm password is required".tr;
                              }
                              if (value != newController.text) {
                                return "Passwords do not match".tr;
                              }
                              return null;
                            },
                          ),
                        ),

                        SizedBox(height: 60.h),

                        /// Submit
                        CustomElevatedButton(
                          text: "Save Change".tr,
                          onPressed: () async {
                            if (_formKey.currentState!.validate())  {
                              final success = await controller.changePassInfo(
                                  oldPass: currentController.text.toString(),
                                  newPass: newController.text.toString(),
                                  confirmPass: confirmController.text.toString()
                              );

                              if(success) {
                                Get.back();
                              } else {
                                Get.snackbar("Error".tr, "Something went wrong".tr);
                              }
                            }
                          },
                        ),
                      ],
                    ),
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
