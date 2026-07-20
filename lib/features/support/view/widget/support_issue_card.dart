import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';

class SupportIssueCard extends StatelessWidget {
  final String topic;
  final String subject;
  final String details;
  final String status;
  final String time;
  final String totalMessage;
  final VoidCallback onTap;

  const SupportIssueCard({
    super.key,
    required this.onTap,
    required this.topic,
    required this.subject,
    required this.details,
    required this.status,
    required this.time,
    required this.totalMessage,
  });

  // Function to get dynamic colors & display text for status
  Map<String, dynamic> getStatusProperties(String status) {
    Color bgColor;
    Color borderColor;
    Color textColor;
    String displayText;

    switch (status.toLowerCase()) {
      case "open":
        bgColor = Color(0xffE4FFED);
        borderColor = Color(0xff88FFB5);
        textColor = Color(0xff00963E);
        displayText = "🟢 Open".tr;
        break;
      case "ongoing":
        bgColor = Color(0xFFFFF3E4);
        borderColor = Color(0xFFFFA742);
        textColor = Color(0xFFF4912E);
        displayText = "🟠 Ongoing".tr;
        break;
      case "resolved":
        bgColor = Color(0xFFE4F0FF);
        borderColor = Color(0xFF6BB1FF);
        textColor = Color(0xFF2065D1);
        displayText = "🔵 Resolved".tr;
        break;
      case "failed":
      case "cancelled":
        bgColor = Color(0xFFFFE4E4);
        borderColor = Color(0xFFFF6B6B);
        textColor = Color(0xFFD10000);
        displayText =
        "🔴 ${status[0].toUpperCase()}${status.substring(1).toLowerCase()}";
        break;
      default:
        bgColor = Colors.grey[200]!;
        borderColor = Colors.grey;
        textColor = Colors.black;
        displayText = status;
    }

    return {
      "bgColor": bgColor,
      "borderColor": borderColor,
      "textColor": textColor,
      "displayText": displayText,
    };
  }

  @override
  Widget build(BuildContext context) {
    final statusProps = getStatusProperties(status);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: onTap,
        child: CustomContainer(
          color: Colors.transparent,
          padding: EdgeInsets.all(12),
          borderColor: Color(0xffDFE3E8),
          borderRadius: 12,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Subject & Status Row
              Row(
                children: [
                  Expanded(
                    child: Text(
                      subject.toString(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.style(
                        color: AppColors.textColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(width: 4
                      .w),
                  // Dynamic Status Container
                  CustomContainer(
                    height: 30.h,
                    width: 100,
                    borderRadius: 22,
                    color: statusProps["bgColor"],
                    borderColor: statusProps["borderColor"],
                    padding: EdgeInsets.zero,
                    child: Center(
                      child: Text(
                        statusProps["displayText"],
                        style: AppTextStyle.style(
                          color: statusProps["textColor"],
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Topic
              Text(
                topic.toString(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),

              SizedBox(height: 8.h),

              // Details
              Text(
                details.toString(),
                style: AppTextStyle.style(
                  color: AppColors.subtitleColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),

              SizedBox(height: 10.h),

              // Divider
              Container(
                height: 0.8.h,
                width: double.infinity,
                color: Color(0xffDFE3E8),
              ),

              SizedBox(height: 10.h),

              // Time & Message Row
              Row(
                children: [
                  SvgPicture.asset(
                    AppImages.supportClock,
                    height: 20.h,
                    width: 20.w,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    time.toString(),
                    style: AppTextStyle.style(
                      color: AppColors.subtitleColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  // Spacer(),
                  //
                  // SvgPicture.asset(
                  //   AppImages.miniChatIcon,
                  //   height: 20.h,
                  //   width: 20.w,
                  // ),
                  // SizedBox(width: 8.w),
                  // Text(
                  //   totalMessage.toString(),
                  //   style: AppTextStyle.style(
                  //     color: AppColors.subtitleColor,
                  //     fontSize: 14.sp,
                  //     fontWeight: FontWeight.w400,
                  //   ),
                  // ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
