import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../../util/text_style/app_text_style.dart';



class BookOrDecline extends StatelessWidget {
  final VoidCallback onBook;
  final VoidCallback onDecline;
  const BookOrDecline({
    super.key, required this.onBook, required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0xffD4D4D4).withValues(alpha: 0.19),
              blurRadius: 6,
              spreadRadius: 0,
              offset: Offset(0, -4),
            )
          ]
      ),
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            GestureDetector(
              onTap: onDecline,
              child: CustomContainer(
                height: 48.h,
                borderRadius: 8,
                padding: EdgeInsets.zero,
                child: Center(
                  child:  Text(
                    "Decline".tr,
                    style: AppTextStyle.style(
                      color: AppColors.textColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h,),
            CustomElevatedButton(text: "Book for service".tr, onPressed: onBook),
            SizedBox(height: 10.h,)
          ],
        ),
      ),
    );
  }
}
