import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/features/auth/view/screens/set_skill/view_skills_screen.dart';
import 'package:tapeit12/features/user/drawer/drawer_screen.dart';
import 'package:tapeit12/features/user/profile/controller/edit_profile_controller.dart';
import 'package:tapeit12/features/user/profile/screen/edit_profile_screen.dart';
import 'package:tapeit12/features/user/profile/widget/profile_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../common/widgets/user_app_bar.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../user_type_controller/user_type_controller.dart';


class UserProfileScreen extends StatelessWidget {
  static const routeName = '/user-profile';

   UserProfileScreen({super.key});

  final EditProfileController controller = Get.find<EditProfileController>();
  final UserTypeController userTypeController = Get.find<UserTypeController>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: UserCustomDrawer(),
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          UserAppBar(),
          Expanded(child: Obx( () {

            return controller.isGetProfileLoading.value == true? ProfileShimmer() :

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipOval(
                        child: CustomNetworkImage(imageUrl: controller.profileModel.value?.data?.auth?.avatar.toString()??"", height: 100.h, width: 100.w,))
                  ],
                ),
                SizedBox(height: 24.h,),
                LabelValue(label: "First Name".tr, value: controller.profileModel.value?.data?.auth?.firstName.toString()??"",),
                LabelValue(label: "Last Name".tr, value: controller.profileModel.value?.data?.auth?.lastName.toString()??""),
                LabelValue(label: "Email".tr, value: controller.profileModel.value?.data?.auth?.email.toString()??""),
                Expanded(child: SizedBox()),
                userTypeController.userType.value.toString() == "contractor"? Column(
                  children: [
                    CustomElevatedButton(text: "Manage Skill's".tr, onPressed: () {
                      Get.toNamed(ViewSkillScreen.routeName);
                    }, backgroundColor: Color(0xff818089).withValues(alpha: 0.6),),
                    SizedBox(height: 10.h,)
                  ],
                ) : SizedBox(),

                CustomElevatedButton(text: "Edit".tr, onPressed: () {
                  Get.toNamed(EditProfileScreen.routeName);
                }),
                SizedBox(height: 36.h,),

              ],
            ),
          );
          }
          )

          )
        ],
      )),
    );
  }
}

class LabelValue extends StatelessWidget {
  final String label;
  final String value;
  const LabelValue({
    super.key, required this.label, required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.style(
              color: AppColors.subtitleColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400),
        ),
        SizedBox(height: 2.h,),
        Text(
          value,
          style: AppTextStyle.style(
              color: AppColors.textColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 12.h,),
      ],
    );
  }
}
