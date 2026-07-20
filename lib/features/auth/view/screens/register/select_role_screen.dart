import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/features/auth/controller/register_controller.dart';
import 'package:tapeit12/features/auth/view/screens/register/register_screen.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../../util/app_constants/app_constants.dart';
import '../../../../../util/helper/sharepreference_class.dart';
import '../../../../../util/text_style/app_text_style.dart';


class SelectRoleScreen extends StatelessWidget {
  static const String routeName = '/SelectRoleScreen';

   SelectRoleScreen({super.key});

  final RegisterController controller = Get.find<RegisterController>();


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
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                    child: SvgPicture.asset(AppImages.authBackIcon, height: 32.h, width: 32.w,)
                )
              ],
            ),
            SizedBox(height: 24.h,),
            Text(
              "What do you want to do?".tr,
              style: AppTextStyle.style(
                fontSize: 24.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textColor,
              ),
            ),
            SizedBox(height: 4.h,),
            Text(
              "Get started by choosing how you want to use the app — to hire or to work.".tr,
              style: AppTextStyle.style(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.subtitleColor,
              ),
            ),
            SizedBox(height: 24.h,),
            Obx(() => GestureDetector(
              onTap: () async {
                await SharedPreferencesClass.setValue(AppConstants.profileType, "customer");
                controller.toggleRole("user");
              },
              child: CustomContainer(
                borderColor: controller.selectedRole.value == "user" ? Color(0xff5383D3) : Color(0xffDFE3E8),
                borderWidth: 1.h,
                borderRadius: 16.r,
                color: Colors.transparent,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(AppImages.userRoleSvg, height: 48.h, width: 48.w,),
                    SizedBox(width: 8.w,),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Find specialists for my tasks".tr,
                          style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 4.h,),
                        Text(
                          "Hire professionals to get your home tasks done.".tr,
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.subtitleColor,
                          ),
                        ),
                      ],
                    ))

                  ],
                ),
              ),
            )),
            SizedBox(height: 16.h,),
            Obx(() => GestureDetector(
              onTap: () async {
                await SharedPreferencesClass.setValue(AppConstants.profileType, "contractor");
                controller.toggleRole("service");
              },
              child: CustomContainer(
                borderColor: controller.selectedRole.value == "service" ? Color(0xff774FC9) : Color(0xffDFE3E8),
                borderWidth: 1.h,
                borderRadius: 16.r,
                color: Colors.transparent,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(AppImages.contractorRoleSvg, height: 48.h, width: 48.w,),
                    SizedBox(width: 8.w,),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Take orders and make money".tr,
                          style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 4.h,),
                        Text(
                          "Provide services and grow your business.".tr,
                          style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: AppColors.subtitleColor,
                          ),
                        ),
                      ],
                    ))

                  ],
                ),
              ),
            )),
            Spacer(),
            CustomElevatedButton(text: "Continue".tr, onPressed: () async {

              final userType = await SharedPreferencesClass.getValue(AppConstants.profileType);

              if (kDebugMode) {
                print('=======================================selected usertype is:$userType');
              }
              Get.toNamed(RegisterScreen.routeName);
            }),
            SizedBox(height: 30.h,)

          ],
        ),
      )),
    );
  }
}
