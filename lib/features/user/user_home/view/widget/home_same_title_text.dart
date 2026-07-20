import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';


class HomeSameTitleText extends StatelessWidget {
  final String blackText;
  final String blueText;
  const HomeSameTitleText({
    super.key, required this.blackText, required this.blueText,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: blackText + " ", // add a space if needed
            style: AppTextStyle.style(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textColor,
            ),
          ),
          TextSpan(
            text: blueText,
            style: AppTextStyle.style(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
