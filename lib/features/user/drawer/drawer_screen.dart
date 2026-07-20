import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/features/about_privacy_terms/view/screens/about_screen.dart';
import 'package:tapeit12/features/about_privacy_terms/view/screens/terms_screen.dart';
import 'package:tapeit12/features/contractor/contractor_bottom_nav/view/contractor_bottom_nav.dart';
import 'package:tapeit12/features/contractor/subscription_plan/view/screen/wallet_screen.dart';
import 'package:tapeit12/features/user/bottom_nav/view/user_bottom_nav_screen.dart';
import 'package:tapeit12/features/user/change_password/view/screen/change_password_screen.dart';
import 'package:tapeit12/features/user/profile/controller/edit_profile_controller.dart';
import 'package:tapeit12/features/user_type_controller/user_type_controller.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../common/widgets/logout_dialogue.dart';
import '../../../util/app_colors/app_colors.dart';
import '../../../util/app_constants/app_constants.dart';
import '../../../util/helper/sharepreference_class.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../auth/view/screens/login_forgot/login_screen.dart';
import '../../support/view/screen/support_screen.dart';



class UserCustomDrawer extends StatefulWidget {
   UserCustomDrawer({super.key});

  @override
  State<UserCustomDrawer> createState() => _UserCustomDrawerState();
}

class _UserCustomDrawerState extends State<UserCustomDrawer> {
  final UserTypeController userTypeController = Get.find<UserTypeController>();
  final EditProfileController editProfileController = Get.find<EditProfileController>();


  @override
  void initState() {
    // TODO: implement initState
    userTypeController.loadUserType();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          SizedBox(height: 16.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SvgPicture.asset(AppImages.cross, height: 24.h, width: 24.w,),
              SizedBox(width: 18.w,)
            ],
          ),
          SizedBox(height: 20.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(width: 20.h,),
              ClipOval(child: CustomNetworkImage(imageUrl: editProfileController.profileModel.value?.data?.auth?.avatar.toString()??"", height: 56.h, width: 56.w,)),
              SizedBox(width: 12.w,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${editProfileController.profileModel.value?.data?.auth?.firstName.toString()??""} ${editProfileController.profileModel.value?.data?.auth?.lastName.toString()??""}",
                    style: AppTextStyle.style(
                      color: AppColors.textColor,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 2.h,),
                  Text(
                    editProfileController.profileModel.value?.data?.auth?.email.toString()??"",
                    style: AppTextStyle.style(
                      color: AppColors.subtitleColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              )
            ],
          ),
          SizedBox(height: 20.h,),
          Container(height: 1.h, width: double.infinity, color: Color(0xffEBEBEB),),
          SizedBox(height: 28.h,),
          SlideMenuItem(
            onTap: () {
              Get.toNamed(AboutScreen.routeName);
            },
            title: 'About us'.tr,
          ),
          SlideMenuItem(
            onTap: () {},
            title: 'Privacy policy'.tr,
          ),
          SlideMenuItem(
            onTap: () {
              Get.toNamed(TermsScreen.routeName);
            },
            title: 'Terms and conditions'.tr,
          ),

          /// switch profile ====================
          SizedBox(
            child: Obx(() {
              if(editProfileController.isSwitchLoading.value) {
                return SizedBox(height: 40,width: double.infinity, child: Center(child: CircularProgressIndicator(),),);
              }
                return SlideMenuItem(
                  onTap: () async {
                    if (kDebugMode) {
                      print(userTypeController.userType.value.toString());
                    }

                    if(userTypeController.userType.value.toString() == "contractor") {
                      bool success = await editProfileController.switchProfileInfo('customer');
                      if(success) {
                        await SharedPreferencesClass.setValue(AppConstants.isLogIn, "customerLoggedIn");
                        await SharedPreferencesClass.setValue(AppConstants.profileType, 'customer');
                        Get.offAllNamed(UserBottomNavScreen.routeName);
                      }
                    } else {
                      bool success = await editProfileController.switchProfileInfo('contractor');
                      if(success) {
                        await SharedPreferencesClass.setValue(AppConstants.isLogIn, "contractorLoggedIn");
                        await SharedPreferencesClass.setValue(AppConstants.profileType, 'contractor');
                        Get.offAllNamed(ContractorBottomNavScreen.routeName);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("You are not authorized")));
                      }
                    }
                  },
                  title: userTypeController.userType.value.toString() == "contractor"? 'Switch into Customer profile'.tr : 'Switch into business profile'.tr,
                );
              }
            ),
          ),
          Obx(() {

            return userTypeController.userType.value.toString() == "contractor" ? SlideMenuItem(
              onTap: () {
                Get.toNamed(WalletScreen.routeName);
              },
              title: 'Wallet'.tr,
            ) : SizedBox();
          }),
          SlideMenuItem(
            onTap: () {
              Get.toNamed(UserChangePasswordScreen.routeName);
            },
            title: 'Change password'.tr,
          ),
          SlideMenuItem(
            onTap: () {
              Get.toNamed(SupportScreen.routeName);
            },
            title: 'Support Center'.tr,
          ),
          Expanded(child: SizedBox()),
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return LogoutDialog(
                    onCancel: () => Navigator.pop(context),
                    onConfirm: () async {
                      await SharedPreferencesClass.setValue(AppConstants.isLogIn, "false");
                      Get.offAllNamed(LoginScreen.routeName);
                    },
                  );
                },
              );
            },
            child: Row(
              children: [
                SizedBox(width: 20.w,),
                SvgPicture.asset(AppImages.logout, height: 20.h, width: 20.w,),
                SizedBox(width: 8.w,),
                Text(
                  'Log Out'.tr,
                  style: AppTextStyle.style(
                    color: Color(0xffFF4842),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h,)


        ],
      ),
    );
  }
}

class SlideMenuItem extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  const SlideMenuItem({
    super.key, required this.onTap, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(left: 20, right: 20, bottom: 14), child: GestureDetector(
      onTap: onTap,
      child: SizedBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 14.h,),
            Container(height: 1.h, width: double.infinity, color: Color(0xffEBEBEB),),

          ],
        ),
      ),
    ),);
  }
}