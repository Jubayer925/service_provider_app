import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/features/auth/controller/register_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import 'package:tapeit12/util/text_style/app_text_style.dart';

import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';

class RegisterScreen extends StatelessWidget {
  static const String routeName = '/register';
  RegisterScreen({super.key});

  final RegisterController controller = Get.find<RegisterController>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 36.h),
                  Text(
                    "Create Your Account".tr,
                    style: AppTextStyle.style(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "Sign up on ServiPro today to explore, connect, and start your journey easily.".tr,
                    style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 30.h),

                  // First Name
                  Text(
                    "First Name".tr,
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    height: 48.h,
                    controller: firstNameController,
                    hintText: "Enter your first name".tr,
                    leftIcon: SvgPicture.asset(
                      AppImages.fieldPerson,
                      height: 20.h,
                      width: 20.w,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your first name".tr;
                      } else if (value.length < 2) {
                        return "Minimum 2 characters required".tr;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),

                  // Last Name
                  Text(
                    "Last Name".tr,
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    height: 48.h,
                    controller: lastNameController,
                    hintText: "Enter your last name".tr,
                    leftIcon: SvgPicture.asset(
                      AppImages.fieldPerson,
                      height: 20.h,
                      width: 20.w,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your last name".tr;
                      } else if (value.length < 2) {
                        return "Minimum 2 characters required".tr;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),

                  // Email
                  Text(
                    "Email Address".tr,
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  CustomTextField(
                    height: 48.h,
                    controller: emailController,
                    hintText: "Enter your email address".tr,
                    leftIcon: SvgPicture.asset(
                      AppImages.fieldMail,
                      height: 20.h,
                      width: 20.w,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your email".tr;
                      } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                          .hasMatch(value)) {
                        return "Please enter a valid email".tr;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.h),

                  // Password
                  Text(
                    "Password".tr,
                    style: AppTextStyle.style(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Obx(
                        () => CustomTextField(
                      height: 48.h,
                      obscureText: controller.isPasswordHidden.value,
                      toggleVisibility: controller.togglePasswordVisibility,
                      isPassword: true,
                      controller: passwordController,
                      hintText: "Enter your password".tr,
                      leftIcon: SvgPicture.asset(
                        AppImages.fieldLock,
                        height: 20.h,
                        width: 20.w,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your password".tr;
                        } else if (value.length < 8) {
                          return "Password must be at least 8 characters".tr;
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Confirm Password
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
                      height: 48.h,
                      obscureText: controller.isConfirmPasswordHidden.value,
                      toggleVisibility: controller.toggleConfirmPasswordVisibility,
                      isPassword: true,
                      controller: confirmPasswordController,
                      hintText: "Enter your confirm password".tr,
                      leftIcon: SvgPicture.asset(
                        AppImages.fieldLock,
                        height: 20.h,
                        width: 20.w,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your password".tr;
                        } else if (value.length < 8) {
                          return "Password must be at least 8 characters".tr;
                        } else if (passwordController.text != confirmPasswordController.text) {
                          return "Password mismatch".tr;
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height: 10.h),

                  // Checkbox + Terms
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: controller.toggleCheckbox,
                        child: Obx(
                              () => Container(
                            width: 16.w,
                            height: 16.h,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.c979797,
                                width: 1.w,
                              ),
                              borderRadius: BorderRadius.circular(4.r),
                              color: controller.isChecked.value
                                  ? AppColors.primaryColor
                                  : AppColors.whiteColor,
                            ),
                            child: controller.isChecked.value
                                ? Icon(Icons.check, size: 12.w, color: Colors.white)
                                : null,
                          ),
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: RichText(
                          textAlign: TextAlign.start,
                          softWrap: true,
                          overflow: TextOverflow.visible,
                          text: TextSpan(
                            style: TextStyle(
                              color: AppColors.textColor,
                              fontSize: 14.sp,
                            ),
                            children: [
                              TextSpan(text: 'I agree to the '.tr),
                              TextSpan(
                                text: 'Terms of Service'.tr,
                                style: TextStyle(
                                  color: AppColors.primaryColor,
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                ),
                              ),
                              TextSpan(text: ' ${'and'.tr} '),
                              TextSpan(
                                text: 'Privacy Policy'.tr,
                                style: TextStyle(
                                  color: AppColors.primaryColor,
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 32.h),

                  // Sign In Button
                  CustomElevatedButton(
                    text: "Sign In".tr,
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final userType = await SharedPreferencesClass.getValue(AppConstants.profileType);
                        controller.email.value = emailController.text;
                        controller.signUpInfo(
                          firstNameController.text,
                          lastNameController.text,
                          emailController.text,
                          passwordController.text,
                          confirmPasswordController.text,
                          userType.toString(),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
