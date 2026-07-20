import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../common/widgets/custom_container.dart';
import '../../../../util/text_style/app_text_style.dart';


class IdUploadContainer extends StatelessWidget {
  final VoidCallback onTap;
  const IdUploadContainer({
    super.key, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomContainer(
        height: 140.h,
        width: double.infinity,
        borderRadius: 8,
        color: Color(0xffF9FAFB),
        child: Column(
          children: [
            SvgPicture.asset(AppImages.uploadIcon, height: 32.h, width: 32.w,),
            SizedBox(height: 8.h,),
            Text(
              "Click to upload",
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),

            ),
            SizedBox(height: 6.h,),
            Text(
              "Max file size: 10 MB",
              style: AppTextStyle.style(
                color: Color(0xff919191),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),

            ),
          ],
        ),
      ),
    );
  }
}
