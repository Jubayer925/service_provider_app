import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../util/text_style/app_text_style.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: const Color(0xffE4FFED),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xff88ffb5)),
      ),
      child: Center(
        child: Text(
          status,
          style: AppTextStyle.style(
            color: const Color(0xff00963E),
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
