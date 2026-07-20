import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/util/app_images/app_images.dart';

import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';

class UploadPhotoContainer extends StatelessWidget {
  final VoidCallback? onTap;
  const UploadPhotoContainer({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomContainer(
        color: Color(0xfff9fafb),
        borderRadius: 12,
        //borderColor: Color(0xffDFE3E8),
        borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
        height: 174.h,
        width: double.infinity,
        child: Center(
          child: Column(
            children: [
              SvgPicture.asset(AppImages.colorfulUpload, height: 48.h, width: 48.w,),
              SizedBox(height: 10.h,),
              Text(
                "Upload photos".tr,
                style: AppTextStyle.style(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor),
              ),
              SizedBox(height: 6.h,),
              Text(
                "PNG, JPG up to 10 MB".tr,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor.withValues(alpha: 0.5)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
