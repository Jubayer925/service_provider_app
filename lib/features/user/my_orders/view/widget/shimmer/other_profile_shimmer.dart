import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class BidderProfileShimmer extends StatelessWidget {
  const BidderProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: CircleAvatar(
                radius: 50.r,
                backgroundColor: Colors.grey,
              ),
            ),
            SizedBox(height: 10.h),
            Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                height: 18.h,
                width: 150.w,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 5.h),
            Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(
                height: 14.h,
                width: 200.w,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) => Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    width: 20.w,
                    height: 14.h,
                    color: Colors.grey,
                  ),
                ),
              )),
            ),
            SizedBox(height: 20.h),
            Column(
              children: List.generate(3, (index) => Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12.h),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(radius: 20.r, backgroundColor: Colors.white),
                            SizedBox(width: 8.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(height: 12.h, width: 100.w, color: Colors.white),
                                SizedBox(height: 4.h),
                                Container(height: 10.h, width: 60.w, color: Colors.white),
                              ],
                            ),
                            Spacer(),
                            Container(height: 12.h, width: 30.w, color: Colors.white),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Container(height: 10.h, width: double.infinity, color: Colors.white),
                        SizedBox(height: 4.h),
                        Container(height: 10.h, width: double.infinity, color: Colors.white),
                        SizedBox(height: 4.h),
                        Container(height: 10.h, width: 250.w, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              )),
            ),
          ],
        ),
      ),
    );
  }
}
