import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/text_style/app_text_style.dart';




class FeaturedCard extends StatelessWidget {
  final dynamic wid;
  final VoidCallback onClick;
  final String budget;
  final String image;
  final String title;
  final String category;
  final String services;
  final String timeline;

  const FeaturedCard({
    super.key,this.wid, required this.onClick, required this.budget, required this.title, required this.category, required this.services, required this.timeline, required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(bottom: 12),child: GestureDetector(
      onTap: onClick,
      child: Container(
        width: wid?? double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color(0xffe7eff6)
        ),
        child: Padding(padding: EdgeInsets.all(8), child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CustomNetworkImage(imageUrl: image, height: 95.h, width: 95.w,),
                Positioned(
                  left: 0,
                  top: 0,
                  child: Container(
                    height: 22.h,
                    width: 64.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.primaryColor,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.local_fire_department_outlined, color: AppColors.whiteColor, size: 10,),
                        SizedBox(width: 2.w,),
                        Text(
                          "Promoted".tr,
                          style: AppTextStyle.style(
                              fontSize: 8.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.whiteColor),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            SizedBox(width: 12.w,),
            Expanded(child: Column(
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.style(
                    color: AppColors.textColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                KeyValueString(
                  ky: "Budget:".tr,
                  value: budget,
                  color: AppColors.primaryColor,

                ),
                KeyValueString(
                  ky: "Category:".tr,
                  value: category,
                ),
                KeyValueString(
                  ky: "Services".tr,
                  value: services,
                ),
                KeyValueString(
                  ky: "Timeline:".tr,
                  value: timeline,
                )


              ],
            ))
          ],
        ),),

      ),
    ), );
  }
}

class KeyValueString extends StatelessWidget {
  final dynamic fontSize;
  final Color? color;
  final String ky;
  final String value;

  const KeyValueString({
    super.key, required this.ky, required this.value, this.color, this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          ky,
          style: AppTextStyle.style(
            color: AppColors.subtitleColor,
            fontSize: fontSize ?? 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),

        Text(
          value,
          style: AppTextStyle.style(
            color: color ?? AppColors.textColor,
            fontSize: fontSize ?? 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}