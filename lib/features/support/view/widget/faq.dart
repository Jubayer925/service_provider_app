import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/support_controller.dart';

class Faq extends StatelessWidget {
  final SupportController controller;
  const Faq({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              AppImages.faqIcon,
              height: 48.h,
              width: 48.w,
            ),
            SizedBox(
              width: 12.w,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Frequently Asked Questions".tr,
                    style: AppTextStyle.style(
                      color: AppColors.textColor,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    "Quick answers to common questions".tr,
                    maxLines: 2,
                    style: AppTextStyle.style(
                      color: AppColors.subtitleColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
        SizedBox(
          height: 20.h,
        ),
        Obx(() {
          final faqList = controller.faqModel.value?.data ?? [];

          return ListView.builder(
            padding: EdgeInsets.all(0.w),
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: faqList.length,
            itemBuilder: (context, index) {
              final faq = faqList[index];

              return FaqItem(
                index: index,
                question: faq.question ?? '',
                answer: faq.answer ?? '',
                controller: controller,
              );
            },
          );
        }),
      ],
    );
  }
}

/// faq item widget

class FaqItem extends StatelessWidget {
  final int index;
  final String question;
  final String answer;
  final SupportController controller;

  const FaqItem({
    super.key,
    required this.index,
    required this.question,
    required this.answer,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isExpanded = controller.expandedFaqIndex.value == index;

      return Column(
        children: [
          GestureDetector(
            onTap: () => controller.toggleFaq(index),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    question,
                    style: AppTextStyle.style(
                      color: AppColors.textColor,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                AnimatedRotation(
                  turns: isExpanded ? 0.5 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    Icons.keyboard_arrow_down_sharp,
                    size: 20,
                    color: AppColors.textColor,
                  ),
                ),
              ],
            ),
          ),

          /// ===== Expand / Collapse Content =====
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: EdgeInsets.only(top: 16.h),
              child: Text(
                answer,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),

          SizedBox(height: 20.h),
          Container(
            height: 1.h,
            width: double.infinity,
            color: const Color(0xffeeeeee),
          ),
        ],
      );
    });
  }
}
