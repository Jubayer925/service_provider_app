import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../screen/post_now_screen.dart';

class PostNowCard extends StatelessWidget {
  const PostNowCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Image.asset(AppImages.postNowBg, height: 147.h, width: double.infinity,),
        Positioned(
          left: 16,
          bottom: 16,
          top: 16,
          child: SizedBox(width: 176.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Find Trusted Experts for Any Task - Post Your Request Today.".tr,
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.whiteColor),
                ),

                GestureDetector(
                  onTap: (){
                    Get.toNamed(PostNowScreen.routeName);
                  },
                  child: Container(
                    height: 36.h,
                    width: 103.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text(
                        "Post now!".tr,
                        style: AppTextStyle.style(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor),
                      ),
                    ),
                  ),
                )

              ],
            ),
          ),
        ),
        Positioned(
            bottom: 0,
            left: 110,
            child: Image.asset(AppImages.postNowGirl, height: 171.h, width: 249.w,)
        )
      ],
    );
  }
}
