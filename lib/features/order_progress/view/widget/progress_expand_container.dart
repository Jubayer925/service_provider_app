import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tapeit12/features/order_progress/controller/order_progress_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';


class ProgressExpandContainer extends StatelessWidget {
  const ProgressExpandContainer({
    super.key,
    required this.controller,
  });

  final OrderProgressController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40.h,
      color: Color(0xffF8F8F8),
      child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Row(
        children: [
          Text(
            "Progress",
            style: AppTextStyle.style(
              color: AppColors.textColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          Spacer(),
          GestureDetector(
              onTap: () {
                controller.toggleExpanded();
              },
              child: SvgPicture.asset(AppImages.dropIcon, height: 24.h, width: 24.w,))
        ],
      ),),
    );
  }
}

