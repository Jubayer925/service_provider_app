import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/features/user/notification/view/screen/user_notification_screen.dart';
import 'package:tapeit12/features/user/profile/controller/edit_profile_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_constants/app_constants.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import 'package:tapeit12/util/helper/sharepreference_class.dart';
import '../../../../util/text_style/app_text_style.dart';


class UserAppBar extends StatefulWidget {
  final bool? isUserHome;
    UserAppBar({
    super.key, this.isUserHome = false,
  });

  @override
  State<UserAppBar> createState() => _UserAppBarState();
}

class _UserAppBarState extends State<UserAppBar> {
  final EditProfileController editProfileController = Get.find<EditProfileController>();

  String location = "";

  @override
  void initState() {
    super.initState();
    loadLocation();
  }

  void loadLocation() async {
    final loc = await SharedPreferencesClass.getValue(AppConstants.kKeyLocation);
    if (mounted) {
      setState(() {
        location = loc ?? "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Obx(() {
            return editProfileController.isGetProfileLoading.value
                ? UserAppBarShimmer()
                : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Builder(
                        builder: (context) => GestureDetector(
                          onTap: () {
                            Scaffold.of(context).openDrawer();
                          },
                          child: widget.isUserHome == false? SvgPicture.asset(
                            AppImages.threeLine,
                            height: 44.h,
                            width: 44.w,
                          ) : Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(4, 4),
                                 blurRadius: 4,
                                 spreadRadius: 0,
                                 color: Colors.black.withValues(alpha: 0.10)
                                )
                              ]
                            ),
                            child: SvgPicture.asset(
                              AppImages.userNewHomeThreeLine,
                              height: 44.h,
                              width: 44.w,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${'Hello'.tr}, ${editProfileController.profileModel.value?.data?.auth?.firstName ?? ""} 👋',
                              style: AppTextStyle.style(
                                  color: AppColors.textColor,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  AppImages.location,
                                  height: 14.h,
                                  width: 14.w,
                                ),
                                SizedBox(width: 4.w),
                                Expanded(
                                  child: Text(
                                    location,
                                    maxLines:1,
                                    overflow : TextOverflow.ellipsis,
                                    style: AppTextStyle.style(
                                        color: AppColors.subtitleColor,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(width: 20.w),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(UserNotificationScreen.routeName);
                  },
                  child: SvgPicture.asset(
                    AppImages.notification,
                    height: 24.h,
                    width: 24.w,
                  ),
                ),
                SizedBox(width: 12.w),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: CustomNetworkImage(
                    imageUrl: editProfileController.profileModel.value?.data?.auth?.avatar ?? "",
                    height: 44.h,
                    width: 44.w,
                    fit: BoxFit.cover,
                  ),
                )
              ],
            );
          }),
        ),
        SizedBox(height: 16.h),
        Container(height: 1.h, width: double.infinity, color: Color(0xffF2F2F2))
      ],
    );
  }
}






/// shimmer

class UserAppBarShimmer extends StatelessWidget {
  const UserAppBarShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Left section
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        height: 44.h,
                        width: 44.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 14.h,
                            width: 120.w,
                            color: Colors.white,
                          ),
                          SizedBox(height: 6.h),
                          Container(
                            height: 12.h,
                            width: 90.w,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 20.w),

                /// Notification icon
                Container(
                  height: 24.h,
                  width: 24.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),

                SizedBox(width: 20.w),

                /// Avatar
                ClipOval(
                  child: Container(
                    height: 36.h,
                    width: 36.w,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Container(
          height: 1.h,
          width: double.infinity,
          color: const Color(0xffF2F2F2),
        ),
      ],
    );
  }
}
