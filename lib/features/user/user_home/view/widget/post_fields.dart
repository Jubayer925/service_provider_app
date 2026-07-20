import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/features/user/user_home/view/screen/post_now_screen.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';


class PostFields extends StatelessWidget {
  const PostFields({
    super.key,
    required this.descriptionController,
    required this.budgetController,
    required this.fromController,
    required this.toController,
  });

  final TextEditingController descriptionController;
  final TextEditingController budgetController;
  final TextEditingController fromController;
  final TextEditingController toController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostNowSameText(
          text: "Description about service?".tr,
        ),
        SizedBox(height: 8.h,),
        CustomTextField(
          leftIcon: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(AppImages.fieldDescription, height: 36.h, width: 36.w,),
              SizedBox(height: 66.h,)
            ],
          ),
          height: 110.h,
          hintText: "You can add some descriptions about the service...".tr,
          controller: descriptionController,
          borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
        ),
        SizedBox(height: 20.h,),
        PostNowSameText(
          text: "Your Budget*".tr,
        ),
        SizedBox(height: 8.h,),
        CustomTextField(
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          inputType: TextInputType.number,
          leftIcon:  SvgPicture.asset(AppImages.fieldPrice, height: 36.h, width: 36.w,),
          hintText: "Enter your budget".tr,
          controller: budgetController,
          borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
        ),
        SizedBox(height: 20.h,),
        PostNowSameText(
          text: "Set timeline to receive your service*".tr,
        ),
        SizedBox(height: 8.h,),
        Row(
          children: [
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "From".tr,
                  style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
                SizedBox(height: 4.h,),
                CustomTextField(
                  onTap: () async {
                    FocusScope.of(context).requestFocus(FocusNode());
                    DateTime now = DateTime.now();
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(now.year, now.month, now.day),
                      lastDate: DateTime(2100),
                    );
                    if (pickedDate != null) {
                      fromController.text =
                      "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                    }
                  },
                  hintText: "DD/MM/YYYY",
                  rightIcon:  SvgPicture.asset(AppImages.fieldTime, height: 36.h, width: 36.w,),
                  read: true,
                  controller: fromController,
                  borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
                )
              ],
            )),
            SizedBox(width: 12.w,),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "To".tr,
                  style: AppTextStyle.style(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
                SizedBox(height: 4.h,),
                CustomTextField(
                  onTap: () async {
                    FocusScope.of(context).requestFocus(FocusNode());
                    DateTime now = DateTime.now();
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(now.year, now.month, now.day),
                      lastDate: DateTime(2100),
                    );
                    if (pickedDate != null) {
                      toController.text =
                      "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                    }
                  },
                  hintText: "DD/MM/YYYY",
                  read: true,
                  borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
                  controller: toController,
                  rightIcon: SvgPicture.asset(AppImages.fieldTime, height: 36.h, width: 36.w,),
                )
              ],
            )),
          ],
        ),
      ],
    );
  }
}