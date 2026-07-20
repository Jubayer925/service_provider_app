import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';

import '../../../../util/text_style/app_text_style.dart';


class InboxAppBar extends StatelessWidget {
  final String name;
  final String img;
  const InboxAppBar({
    super.key, required this.name, required this.img,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFBEBEBE).withValues(alpha: 0.20),
            offset: const Offset(0, 2),
            blurRadius: 6,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding:  EdgeInsets.only(bottom: 10, top: 50),
        child: Row(
          children: [
            SizedBox(width: 20.w,),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
                child: SvgPicture.asset(AppImages.arrowLeft, height: 24.h, width: 24.w,)),
            SizedBox(width: 10.w,),
            ClipOval(
              child: CustomNetworkImage(imageUrl:  img, height: 40.h, width: 40.w,),
            ),
            SizedBox(width: 8.w,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  child: Text(
                    name,
                    style: AppTextStyle.style(
                      color: AppColors.textColor,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      height: 8.h,
                      width: 8.w,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: Color(0xff04ce41)
                      ),
                    ),
                    SizedBox(width: 5.w,),
                    Text(
                      "Online",
                      style: AppTextStyle.style(
                        color: Color(0xff364153),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
