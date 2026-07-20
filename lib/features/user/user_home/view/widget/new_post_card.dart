import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/user/user_home/view/screen/post_now_screen.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';


class NewPostCard extends StatelessWidget {
  const NewPostCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 352.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6100D6), Color(0xFF7E36C8)],
        ),
      ),
      child: Padding(padding: EdgeInsets.all(16.r), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.10),
                borderRadius: BorderRadius.all(Radius.circular(30.r)),
                border: Border.all(width: 1.h, color: Colors.white.withValues(alpha: 0.30))
            ),
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              child: Text(
                "✦ TRUSTED PLATFORM".tr,
                style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.whiteColor,
                ),
              ),),
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              Text(
                "Find ".tr,
                style: AppTextStyle.style(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.whiteColor,
                ),
              ),
              Text(
                "Expert".tr,
                style: AppTextStyle.style(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w700,
                  color: Color(0xffFDE047),
                ),
              ),
            ],
          ),
          Text(
            "Help, Any Task".tr,
            style: AppTextStyle.style(
              fontSize: 28.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.whiteColor,
            ),
          ),
          SizedBox(height: 4.h,),
          Text(
            "Connect with verified professionals in\nyour area — fast & affordable.".tr,
            style: AppTextStyle.style(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.whiteColor,
            ),
          ),
          SizedBox(height: 20.h,),
          GestureDetector(
            onTap: (){
              Get.toNamed(PostNowScreen.routeName);
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(40.r)),
              ),
              child: Padding(padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Post a Request".tr,
                      style: AppTextStyle.style(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff6100D6),
                      ),
                    ),
                    SizedBox(width: 4.w,),
                    Icon(Icons.arrow_forward, size: 16.r, color: Color(0xff6100D6),)
                  ],
                ),),
            ),
          ),
          Spacer(),
          Container(
            height: 73.h,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.10),
                border: Border.all(width: 1.h, color: Colors.white.withValues(alpha: 0.10)),
                borderRadius: BorderRadius.circular(16.r)
            ),
            child: Padding(padding: REdgeInsets.symmetric(horizontal: 8.w, vertical: 14.h),child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "12K+".tr,
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "EXPERTS".tr,
                      style: AppTextStyle.style(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Container(
                  height: double.infinity,
                  width: 1.w,
                  color: Colors.white.withValues(alpha: 0.10),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "98%".tr,
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "SATISFACTION".tr,
                      style: AppTextStyle.style(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Container(
                  height: double.infinity,
                  width: 1.w,
                  color: Colors.white.withValues(alpha: 0.10),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "50+".tr,
                      style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "SERVICES".tr,
                      style: AppTextStyle.style(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ],
                )
              ],
            ),),
          )
        ],
      ),),
    );
  }
}