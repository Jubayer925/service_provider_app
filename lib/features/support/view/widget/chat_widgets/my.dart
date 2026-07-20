import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../data/model/card_details_model.dart';

class MyMessageBubble extends StatelessWidget {
  final Message message;
  const MyMessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final hasAttachment =
        message.attachment != null && message.attachment!.isNotEmpty;

    final hasText =
        message.text != null && message.text!.trim().isNotEmpty;

    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: const Color(0xff2D6A9F),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [

            /// ===== Attachment Image =====
            if (hasAttachment) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  message.attachment!,
                  height: 180.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image, color: Colors.white),
                ),
              ),
              SizedBox(height: 8.h),
            ],

            /// ===== Text Message =====
            if (hasText)
              Text(
                message.text!,
                style: AppTextStyle.style(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),

            SizedBox(height: 6.h),

            /// ===== Time =====
            Text(
              message.createdAt ?? "",
              style: AppTextStyle.style(
                color: Colors.white70,
                fontSize: 11.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
