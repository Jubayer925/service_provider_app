import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/features/support/controller/support_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';


class SupportTabs extends StatelessWidget {
  const SupportTabs({
    super.key,
    required this.controller,
  });

  final SupportController controller;

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      color: Color(0xfff2f2f2),
      borderRadius: 8,
      padding: EdgeInsets.all(8),
      borderColor: Colors.transparent,
      child: Row(
        children: [
          Expanded(child: GestureDetector(
            onTap: () {
              controller.toggleTab("support");
            },
            child: Obx(() => CustomContainer(
              height: 34.h,
              width: double.infinity,
              borderColor: Colors.transparent,
              color: controller.selectedTab.value == "support"? Colors.white : Colors.transparent,
              borderRadius: 8,
              padding: EdgeInsets.zero,
              child: Center(
                child: Text(
                  "My Support Chats".tr,
                  style: AppTextStyle.style(
                    color:  AppColors.textColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            )),
          )),
          SizedBox(width: 20.w,),
          Expanded(child: GestureDetector(
            onTap: () {
              controller.toggleTab("faq");
            },
            child: Obx(() => CustomContainer(
              height: 34.h,
              width: double.infinity,
              color: controller.selectedTab.value == "faq"? Colors.white : Colors.transparent,
              borderRadius: 8,borderColor: Colors.transparent,
              padding: EdgeInsets.zero,
              child: Center(
                child: Text(
                  "FAQs".tr,
                  style: AppTextStyle.style(
                    color:  AppColors.textColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            )),
          ))
        ],
      ),
    );
  }
}
