import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30.h),

            /// Profile Image
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 90.w,
                  width: 90.w,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height: 32.h),

            /// First Name
            _label(),
            SizedBox(height: 6.h),
            _line(width: 160.w),

            SizedBox(height: 24.h),

            /// Last Name
            _label(),
            SizedBox(height: 6.h),
            _line(width: 180.w),

            SizedBox(height: 24.h),

            /// Email
            _label(),
            SizedBox(height: 6.h),
            _line(width: 220.w),

            const Spacer(),

            /// Edit Button
            Container(
              height: 52.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: Colors.white,
              ),
            ),

            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _label() {
    return Container(
      height: 12.h,
      width: 80.w,
      color: Colors.white,
    );
  }

  Widget _line({required double width}) {
    return Container(
      height: 16.h,
      width: width,
      color: Colors.white,
    );
  }
}
