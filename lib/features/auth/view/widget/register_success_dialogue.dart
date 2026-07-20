import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';

import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';



class RegisterSuccessDialogue extends StatelessWidget {
  final VoidCallback onCreateAccount;

  const RegisterSuccessDialogue({
    super.key,
    required this.onCreateAccount,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 0,
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppImages.registerSuccessLogo, height: 170.h, width: double.infinity),
             SizedBox(height: 16.h),
            Text(
              "Congratulations!",
              style: AppTextStyle.style(fontSize: 24,fontWeight: FontWeight.w700),
            ),
             SizedBox(height: 12.h),
            Text(
              "You have successfully Create your account to this App",
              textAlign: TextAlign.center,
              style: AppTextStyle.style(fontSize: 14.sp, fontWeight: FontWeight.w400, color: Color(0xff595C53)),
            ),
             SizedBox(height: 24.h),
            CustomElevatedButton(
              onPressed: onCreateAccount,
              text: "Continue",
            ),
            const SizedBox(height: 16),

          ],
        ),
      ),
    );
  }
}