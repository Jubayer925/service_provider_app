import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../../util/text_style/app_text_style.dart';


class ClearAll extends StatelessWidget {
  final VoidCallback onClear;
  const ClearAll({
    super.key, required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              'Recent'.tr,
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: 10.w,),
            // Container(
            //   height: 18.h,
            //   width: 18.w,
            //   decoration: BoxDecoration(
            //     color: AppColors.primaryColor,
            //     borderRadius: BorderRadius.circular(9),
            //   ),
            //   child: Center(
            //     child: Text(
            //       '3',
            //       style: AppTextStyle.style(
            //         color: AppColors.whiteColor,
            //         fontSize: 10.sp,
            //         fontWeight: FontWeight.w400,
            //       ),
            //     ),
            //   ),
            // )
          ],
        ),

        GestureDetector(
          onTap: onClear,
          child: Text(
            'Clear All'.tr,
            style: AppTextStyle.style(
              color: Color(0xffFF4842),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
