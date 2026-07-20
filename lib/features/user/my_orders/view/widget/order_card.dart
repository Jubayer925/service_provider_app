import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/text_style/app_text_style.dart';




class OrderCard extends StatelessWidget {
  final dynamic wid;
  final VoidCallback onClick;
  final String budget;
  final String title;
  final String category;
  final String services;
  final String timeline;
  final dynamic image;

  const OrderCard({
    super.key,this.wid, required this.onClick, required this.budget, required this.title, required this.category, required this.services, required this.timeline, this.image,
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
            CustomNetworkImage(imageUrl: image??"", height: 95.h, width: 95.w,),
            SizedBox(width: 12.w,),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
        SizedBox(width: 8.w,),

        Expanded(
          child: Text(
            value,
            maxLines: 1,
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.style(
              color: color ?? AppColors.textColor,
              fontSize: fontSize ?? 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}