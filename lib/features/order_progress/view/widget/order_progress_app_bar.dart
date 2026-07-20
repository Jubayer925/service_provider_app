import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';


class OrderProgressAppBar extends StatelessWidget {
  final String title;
  final String orderId;
  const OrderProgressAppBar({
    super.key, required this.title, required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Row(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
            child: SvgPicture.asset(AppImages.arrowLeft, height: 24.h, width: 24.w,)),
        SizedBox(width: 6.w,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h,),
            Text(
              "Order ID: $orderId",
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        )
      ],
    ),);
  }
}

