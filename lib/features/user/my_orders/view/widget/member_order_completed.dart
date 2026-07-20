import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../../util/text_style/app_text_style.dart';


class MemberAndCompleted extends StatelessWidget {
  final String memberSince;
  final String orderCompleted;
  const MemberAndCompleted({
    super.key, required this.memberSince, required this.orderCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomContainer(
            width: double.infinity,
            color: Color(0xfff9fafb),
            borderColor: Color(0xffefefef),
            child: Column(
              children: [
                Text(
                  "Member Since".tr,
                  style: AppTextStyle.style(
                    color: AppColors.subtitleColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 4.h,),
                Text(
                  memberSince,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.style(
                    color: AppColors.primaryColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12.w,),
        Expanded(
          child: CustomContainer(
            width: double.infinity,
            color: Color(0xfff9fafb),
            borderColor: Color(0xffefefef),
            child: Column(
              children: [
                Text(
                  "Order Completed".tr,
                  style: AppTextStyle.style(
                    color: AppColors.subtitleColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 4.h,),
                Text(
                  orderCompleted,
                  style: AppTextStyle.style(
                    color: AppColors.primaryColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

