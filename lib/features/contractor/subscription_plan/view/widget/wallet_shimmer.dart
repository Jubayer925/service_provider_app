import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';

class WalletShimmer extends StatelessWidget {
  const WalletShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Balance Card Shimmer
          CustomContainer(
            padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 20.w),
            color: Colors.white,
            child: Column(
              children: [
                Container(
                  height: 16.h,
                  width: 100.w,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(height: 12.h),
                Container(
                  height: 40.h,
                  width: 150.w,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                SizedBox(height: 24.h),
                Container(
                  height: 48.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 32.h),
          
          Container(
            height: 20.h,
            width: 120.w,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          
          SizedBox(height: 16.h),
          
          Row(
            children: [
              Expanded(
                child: CustomContainer(
                  height: 120.h,
                  color: Colors.white,
                  child: const SizedBox(),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: CustomContainer(
                  height: 120.h,
                  color: Colors.white,
                  child: const SizedBox(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
