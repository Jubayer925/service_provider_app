import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';

import '../../../../../../util/text_style/app_text_style.dart';


class BasicPlan extends StatelessWidget {
  final VoidCallback onBasic;
  const BasicPlan({
    super.key, required this.onBasic,
  });

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Basic".tr,
            style: AppTextStyle.style(
              color: AppColors.textColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6.h,),
          Row(
            children: [
              Text(
                "\$2",
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                " / 1 day".tr,
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Highlighted in contractor feed".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Increased visibility for 24 hours".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Track views on your post".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h,),
          CustomElevatedButton(text: "Select Basic".tr, onPressed: onBasic)
        ],
      ),
    );
  }
}







class StandardPlan extends StatelessWidget {
  final VoidCallback onStandard;
  const StandardPlan({
    super.key, required this.onStandard,
  });

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Standard".tr,
            style: AppTextStyle.style(
              color: AppColors.textColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6.h,),
          Row(
            children: [
              Text(
                "\$5",
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                " / 3 day".tr,
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Highlighted in contractor feed".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Top placement in search results".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Instant visibility boost for more responses".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Expanded(
                child: Text(
                  "Track how many contractors viewed your post".tr,
                  maxLines: 2,
                  style: AppTextStyle.style(
                    color: AppColors.subtitleColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h,),
          CustomElevatedButton(text: "Select Standard".tr, onPressed: onStandard)
        ],
      ),
    );
  }
}









class PremiumPlan extends StatelessWidget {
  final VoidCallback onPremium;
  const PremiumPlan({
    super.key, required this.onPremium,
  });

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Premium".tr,
            style: AppTextStyle.style(
              color: AppColors.textColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 6.h,),
          Row(
            children: [
              Text(
                "\$10",
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                " / 7 day".tr,
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Highlighted in contractor feed".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Top placement in search results".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Instant visibility boost for more responses".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Expanded(
                child: Text(
                  "Track how many contractors viewed your post".tr,
                  maxLines: 2,
                  style: AppTextStyle.style(
                    color: AppColors.subtitleColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              SvgPicture.asset(AppImages.greenCheck, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Priority support from our team".tr,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h,),
          CustomElevatedButton(text: "Select Premium".tr, onPressed: onPremium)
        ],
      ),
    );
  }
}
