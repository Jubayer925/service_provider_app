import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../util/text_style/app_text_style.dart';


class ProgressProfileCard extends StatelessWidget {
  final dynamic image;
  final String name;
  final VoidCallback onProfile;
  const ProgressProfileCard({
    super.key,required this.image, required this.name, required this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 66.h,
      color: Color(0xffF8F8F8),
      child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Row(
        children: [
          ClipOval(
            child:CustomNetworkImage(imageUrl:  image, height: 40.h, width: 40.w,),
          ),
          SizedBox(width: 8.w,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                name,
                style: AppTextStyle.style(
                  color: AppColors.textColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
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
          ),
          Spacer(),
          GestureDetector(
            onTap: onProfile,
            child: Text(
              "Profile",
              style: AppTextStyle.style(
                decoration: TextDecoration.underline,
                color: AppColors.primaryColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),),
    );
  }
}
