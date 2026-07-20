import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../util/text_style/app_text_style.dart';

class BanerOfMessage extends StatelessWidget {
  final String title;
  final String subTitle;
  const BanerOfMessage({super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      color: Color(0xff062108),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyle.style(
              color: AppColors.whiteColor,
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h,),
          Text(
            subTitle,
            style: AppTextStyle.style(
              color: AppColors.whiteColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
