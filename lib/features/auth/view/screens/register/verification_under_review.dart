import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../../common/widgets/custom_container.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';


class VerificationUnderReview extends StatelessWidget {
  static const String routeName = '/verification_under_review';
  const VerificationUnderReview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 26.h,),
            SvgPicture.asset(AppImages.bigPending, height: 88.h, width: 88.w,),
            SizedBox(height: 16.h,),
            Text(
              "Verification Under Review".tr,
              style: AppTextStyle.style(fontSize: 20.sp,fontWeight: FontWeight.w600, color: AppColors.textColor),
            ),
            SizedBox(height: 4.h,),
            Text(
              "Our team is reviewing your ID submission to verify your identity and account.".tr,
              textAlign: TextAlign.center,
              style: AppTextStyle.style(fontSize: 16.sp,fontWeight: FontWeight.w400, color: AppColors.subtitleColor),
            ),
            SizedBox(height: 32.h,),
            StatusRow(
              icon: AppImages.submitted,
              title: "Account Created".tr,
              subTitle: "Your account has been successfully created".tr,
            ),
            StatusRow(
              icon: AppImages.submitted,
              title: "Email Verified".tr,
              subTitle: "Your email has been confirmed".tr,
            ),
            StatusRow(
              icon: AppImages.submitted,
              title: "ID Submitted".tr,
              subTitle: "Your documents have been received".tr,
            ),
            StatusRow(
              icon: AppImages.underReview,
              title: "Under Review".tr,
              subTitle: "Verification in progress (up to 24 hours)".tr,
            ),
            StatusRow(
              icon: AppImages.approved,
              title: "Approved".tr,
              subTitle: "Start receiving orders".tr,
            ),
            SizedBox(height: 16.h,),
            CustomContainer(
              width: double.infinity,
              color: Color(0xffEFF6FF),
              borderRadius: 8,
              borderColor: Color(0xffBEDBFF),
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(AppImages.blueMail, height: 20.h, width: 20.w,),
                      SizedBox(width: 8.w,),
                      Text(
                        "We'll notify you".tr,
                        style: AppTextStyle.style(fontSize: 16.sp,fontWeight: FontWeight.w500, color: AppColors.primaryColor),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h,),
                  Text(
                    "You'll receive an email notification once your account is approved and ready to use.".tr,
                    style: AppTextStyle.style(fontSize: 14.sp,fontWeight: FontWeight.w400, color: AppColors.primaryColor),
                  ),
                ],
              )
            ),
            SizedBox(height: 24.h,),
            CustomElevatedButton(text: "Go to Home".tr, onPressed: () async {

              // final prefs = sl<SharedPreferences>();
              // await prefs.setString(AppConstants.userRole, "service");
              //
              // Get.toNamed(ContractorBottomNavScreen.routeName);
            }, backgroundColor: Color(0xff818089),),
            SizedBox(height: 20.h,),
            Text(
              "Available after verification approval".tr,
              style: AppTextStyle.style(fontSize: 12.sp,fontWeight: FontWeight.w400, color: Color(0xff717182)),
            ),

          ],
        ),
      )),
    );
  }
}

class StatusRow extends StatelessWidget {
  final dynamic icon;
  final String title;
  final String subTitle;
  const StatusRow({
    super.key,required this.icon, required this.title, required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset(icon, height: 32.h, width: 32.w,),
        SizedBox(width: 10.w,),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.style(fontSize: 16.sp,fontWeight: FontWeight.w500, color: AppColors.textColor),
            ),
            SizedBox(height: 4.h,),
            Text(
              subTitle,
              style: AppTextStyle.style(fontSize: 14.sp,fontWeight: FontWeight.w400, color: AppColors.subtitleColor),
            ),
            SizedBox(height: 16.h,)
          ],
        ))
      ],
    );
  }
}
