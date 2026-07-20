import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/features/user/user_home/controller/user_home_controller.dart';
import 'package:tapeit12/features/user/user_home/view/screen/cat_wise_services.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';

class CategoryGridItem extends StatelessWidget {
  final String id;
  final UserHomeController controller;
  final String icon;
  final String iconFill;
  final String title;

  const CategoryGridItem({
    super.key,
    required this.controller,
    required this.icon,
    required this.iconFill,
    required this.title, required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool isSelected = controller.selectedCat.value == title;

      return GestureDetector(
        onTap: () {
          controller.selectedCat.value = title;
          controller.getCatWiseServicesInfo(id);

          Get.toNamed(UserCatWiseServices.routeName);
        },
        child: Container(
          height: 127.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: getGradientColors(title),
            ),
            boxShadow: [
              // BoxShadow(
              //   color: Colors.black.withValues(alpha: 0.25),
              //   blurRadius: 2,
              //   spreadRadius: 0,
              // ),
            ],
            border: Border.all(
              width: 1,
              color:
              // isSelected
              //     ? AppColors.primaryColor
              //     :
              Colors.transparent,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10),
            child: Stack(
              children: [
                // CustomNetworkImage(
                //   imageUrl:  isSelected ? iconFill : icon,
                //   height: double.infinity,
                //   width: double.infinity,
                //   fit: BoxFit.cover,
                // ),
                // Container(
                //   height: double.infinity,
                //   width: double.infinity,
                //   color: Colors.white,
                // ),
                Positioned(

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                        SvgPicture.asset(
                          title.toLowerCase().contains("beauty")?
                          AppImages.beautyV3 :
                          title.toLowerCase().contains("clean")?
                          AppImages.cleaningV3 : title.toLowerCase().contains("pet")?
                          AppImages.petV3 : title.toLowerCase().contains("mov")?
                          AppImages.moveV3 : title.toLowerCase().contains("repair")?
                          AppImages.repaitV3 : title.toLowerCase().contains("home")?
                          AppImages.homeV3 : AppImages.carV3
                          ,
                          height: 44.h, width: 44.w,),
                        SvgPicture.asset(AppImages.arrow, height: 24.h, width: 24.w,)
                      ],),
                      SizedBox(height: 16.h,),
                      Text(
                        title,
                        textAlign: TextAlign.start,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color:
                          // isSelected
                          //     ? AppColors.primaryColor
                          //     :
                          Color(0xff00101B),
                        ),
                      ),
                      Text(
                        "320 experts",
                        textAlign: TextAlign.start,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color:
                          // isSelected
                          //     ? AppColors.primaryColor
                          //     :
                          Color(0xff364153),
                        ),
                      ),
                    ],
                  )
                ),
              ],
            )
          ),
        ),
      );
    });
  }

  List<Color> getGradientColors(String title) {
    final t = title.toLowerCase();

    if (t.contains("beauty")) {
      return [Color(0xFFFDE5F2), Color(0xFFFAD2EA)];
    } else if (t.contains("clean")) {
      return [Color(0xFFEDE8FF), Color(0xFFDED7FF)];
    } else if (t.contains("pet")) {
      return [Color(0xFFFDF2C3), Color(0xFFFDE791)];
    } else if (t.contains("mov")) {
      return [Color(0xFFFFEFDB), Color(0xFFF5D4AB)];
    } else if (t.contains("repair")) {
      return [Color(0xFFDBFBE4), Color(0xFFBCF9D0)];
    } else if (t.contains("home")) {
      return [Color(0xFFCAF9EF), Color(0xFFA1F5E6)];
    } else {
      return [Color(0xFFDFF1FD), Color(0xFFBEE6FE)];
    }
  }

}
