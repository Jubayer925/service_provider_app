import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../util/text_style/app_text_style.dart';

class TermsScreen extends StatelessWidget {
  static const String routeName = '/terms';

  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child:SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NormalAppBar(title: "Terms & conditions".tr),
            SizedBox(height: 20.h),
        
            TextDescription(
              text: "Last Updated: September 2025\n\nWelcome to ServiPro! By using our app, you agree to the following terms and conditions. Please read them carefully before proceeding.\n\n".tr,
            ),
        
            TextTitle(text: '1. Use of the App\n'.tr),
            TextDescription(
              text: "ServiPro connects customers with independent service providers. You agree to use the app only for lawful purposes and in accordance with our guidelines.\n\n".tr,
            ),
        
            TextTitle(text: '2. User Accounts\n'.tr),
            TextDescription(
              text: "Users must provide accurate information when creating an account. You are responsible for maintaining the confidentiality of your login details.\n\n".tr,
            ),
        
            TextTitle(text: '3. Service Bookings\n'.tr),
            TextDescription(
              text: "All bookings are made directly between customers and service providers. ServiPro is not responsible for any disputes or damages resulting from service interactions.\n\n".tr,
            ),
        
            TextTitle(text: '4. Payments\n'.tr),
            TextDescription(
              text: "All payments made through the app must follow ServiPro’s payment process. Refunds or cancellations are subject to our refund policy.\n\n".tr,
            ),
        
            TextTitle(text: '5. Content and Conduct\n'.tr),
            TextDescription(
              text: "Users must not post false, harmful, or inappropriate content. Any misuse may result in account suspension.\n\n".tr,
            ),
        
            TextTitle(text: '6. Limitation of Liability\n'.tr),
            TextDescription(
              text: "ServiPro acts as a connecting platform only. We are not liable for any issues arising from user interactions or service quality.\n\n".tr,
            ),
        
            TextTitle(text: '7. Updates to Terms\n'.tr),
            TextDescription(
              text: "We may update these terms from time to time. Continued use of the app means you accept the updated terms.\n\n".tr,
            ),
        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "App version 1.0".tr,
                    style: AppTextStyle.style(
                      color: const Color(0xff828282),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      )
      ),
    );
  }
}




class TextDescription extends StatelessWidget {
  final String text;
  final EdgeInsetsGeometry? padding;

  const TextDescription({super.key, required this.text, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        text,
        style: AppTextStyle.style(
          color: const Color(0xff637381),
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}


class TextTitle extends StatelessWidget {
  final String text;
  final EdgeInsetsGeometry? padding;

  const TextTitle({super.key, required this.text, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        text,
        style: AppTextStyle.style(
          color: AppColors.textColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
