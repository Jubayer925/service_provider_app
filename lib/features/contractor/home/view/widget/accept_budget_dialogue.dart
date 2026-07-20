import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import '../../../../../util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';


class BudgetAcceptDialogue extends StatelessWidget {
  final VoidCallback onLogin;

  const BudgetAcceptDialogue({
    super.key,
    required this.onLogin,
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
            SvgPicture.asset(AppImages.resetSuccessLogo, height: 120.h, width: 120.w),
            const SizedBox(height: 16),
            Text(
              "Congratulations, You accept the budget of service cost!".tr,
              textAlign: TextAlign.center,
              style: AppTextStyle.style(fontSize: 20.sp,fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            Text(
              "Please wait while the client reviews your acceptance. The work will begin once the client confirms.".tr,
              textAlign: TextAlign.center,
              style: AppTextStyle.style(fontSize: 14.sp, fontWeight: FontWeight.w400, color: Color(0xff595C53)),
            ),
            const SizedBox(height: 24),
            CustomElevatedButton(
              onPressed: onLogin,
              text: "Done".tr,
            ),
            const SizedBox(height: 16),

          ],
        ),
      ),
    );
  }
}