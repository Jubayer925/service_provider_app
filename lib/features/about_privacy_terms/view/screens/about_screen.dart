import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../util/text_style/app_text_style.dart';

class AboutScreen extends StatelessWidget {
  static const String routeName = '/about';

  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          NormalAppBar(title: "About Us".tr),
          SizedBox(height: 20.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Welcome to ServiPro — Your Trusted Home Service Partner.'.tr,
              style: AppTextStyle.style(
                color: AppColors.textColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: 10.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'ServiPro is a smart platform that connects customers with reliable service professionals for everyday needs. Whether it’s cleaning, beauty, pet care, moving, home maintenance, or repair — we make it simple, fast, and secure.'.tr,
              style: AppTextStyle.style(
                color: Color(0xff637381),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(height: 14.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Our mission is to make your life easier by helping you find trusted specialists anytime, anywhere. With ServiPro, you can book services, track progress, and communicate directly with verified professionals — all in one app.'.tr,
              style: AppTextStyle.style(
                color: Color(0xff637381),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(height: 5.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "We value your time, comfort, and satisfaction.\n\nLet ServiPro handle your tasks, while you focus on what truly matters.".tr,
              style: AppTextStyle.style(
                color: Color(0xff637381),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(height: 10.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "App version 1.0".tr,
                  style: AppTextStyle.style(
                    color: Color(0xff828282),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      )),
    );
  }
}
