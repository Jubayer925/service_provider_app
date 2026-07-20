import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/user/notification/controller/notification_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../widget/clear_widget.dart';

class UserNotificationScreen extends StatefulWidget {
  static const routeName = '/UserNotificationScreen';

  UserNotificationScreen({super.key});

  @override
  State<UserNotificationScreen> createState() => _UserNotificationScreenState();
}

class _UserNotificationScreenState extends State<UserNotificationScreen> {
  final NotificationController notificationController = Get.find<NotificationController>();

  @override
  void initState() {
    // TODO: implement initState
    notificationController.getNotifications();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          NormalAppBar(title: "Notifications"),
          Expanded(child: SingleChildScrollView(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Obx(() {

              if(notificationController.isNotificationLoading.value) {
                return SizedBox(height: 400, child: Center(child: CircularProgressIndicator()));
              }

                return Column(
                  children: [
                    SizedBox(height: 20.h,),
                    ClearAll(onClear: () {  },),
                    SizedBox(height: 20.h,),

                    ListView.builder(
                      itemCount: notificationController.notificationModel.value?.data?.length??0,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {

                        final value = notificationController.notificationModel.value?.data?[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              SvgPicture.asset(AppImages.bellIcon, height: 45.h, width: 45.w,),
                              SizedBox(width: 10.w,),
                              Expanded(child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        value?.data?.title??"",
                                        style: AppTextStyle.style(
                                          color: AppColors.textColor,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        value?.createdAt?.toString()??"",
                                        style: AppTextStyle.style(
                                          color: AppColors.textColor,
                                          fontSize: 10.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),

                                    ],
                                  ),
                                  SizedBox(height: 2.h,),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          value?.data?.message.toString()??"",
                                          style: AppTextStyle.style(
                                            color: AppColors.subtitleColor,
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 5.w,),
                                      // Container(
                                      //   height: 8.h,
                                      //   width: 8.w,
                                      //   decoration: BoxDecoration(
                                      //     borderRadius: BorderRadius.circular(4),
                                      //     color: AppColors.primaryColor
                                      //   ),
                                      // )
                                    ]
                                  ),
                                  SizedBox(height: 10.h,),
                                  index <= 4 ? Divider(color: Color(0xffDBDBDB),) : Container(),

                                ],
                              ))

                            ],
                          ),
                        );
                      },
                    )
                  ],
                );
              }
            ),
          ),))
        ],
      )),
    );
  }
}

