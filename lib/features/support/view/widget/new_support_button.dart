import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';


class NewSupportButton extends StatelessWidget {
  final VoidCallback onTap;
  const NewSupportButton({
    super.key, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.20),
                  blurRadius: 8,
                  offset: Offset(0, 8),
                ),
              ],
              color: Color(0xff00a63e),
              borderRadius: BorderRadius.circular(40.r),
            ),
            height: 48.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomContainer(height: 12.h, width: 12.w, borderRadius: 6.r,color: Colors.white,),
                  SizedBox(width: 12.w,),
                  Text(
                    "Start New Support Chat".tr,
                    style: AppTextStyle.style(
                      color:  AppColors.whiteColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
