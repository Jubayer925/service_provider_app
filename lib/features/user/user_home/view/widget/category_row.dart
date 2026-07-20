import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/user/user_home/controller/user_home_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';



class CategoryRow extends StatelessWidget {
  final dynamic firstIcon;
  final dynamic firstIconFill;
  final dynamic secondIcon;
  final dynamic secondIconFill;
  final String firstString;
  final String secondString;
  final bool? second;

  const CategoryRow({
    super.key,
    required this.controller,required this.firstIcon,required this.firstIconFill,required this.secondIcon,required this.secondIconFill, required this.firstString, required this.secondString, this.second = true
  });

  final UserHomeController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Obx(() => GestureDetector(
          onTap: () {
            controller.selectedCat.value = firstString;
          },
          child: Container(
            height: 88.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: controller.selectedCat.value == firstString? AppColors.primaryColor : Color(0xffDFE3E8)),
            ),
            child: Padding(padding: EdgeInsets.symmetric(vertical: 17), child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(controller.selectedCat.value == firstString? firstIconFill : firstIcon, height: 26.h, width: 26.w,),
                Text(
                  firstString,
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: controller.selectedCat.value == firstString? AppColors.primaryColor : Color(0xff595C53)),
                ),
              ],
            ),),
          ),
        ))
        ),
        second == true? SizedBox(width: 16.w,) : Container(),
        second == true? Expanded(child: Obx(() => GestureDetector(
          onTap: () {
            controller.selectedCat.value = secondString;
          },
          child: Container(
            height: 88.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: controller.selectedCat.value == secondString? AppColors.primaryColor : Color(0xffDFE3E8)),
            ),
            child: Padding(padding: EdgeInsets.symmetric(vertical: 17), child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(controller.selectedCat.value == secondString? secondIconFill : secondIcon, height: 26.h, width: 26.w,),
                Text(
                  secondString,
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: controller.selectedCat.value == secondString? AppColors.primaryColor : Color(0xff595C53)),
                ),
              ],
            ),),
          ),
        ))
        ) : Container()
      ],
    );
  }
}

