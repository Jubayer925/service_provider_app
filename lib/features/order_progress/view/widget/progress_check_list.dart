import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/features/order_progress/controller/order_progress_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../util/app_constants/app_constants.dart';
import '../../../../util/helper/sharepreference_class.dart';
import '../../../../util/text_style/app_text_style.dart';
import 'package:get/get.dart';


class ProgressCheckListCard extends StatelessWidget {
  final String status;
   ProgressCheckListCard({
    super.key, required this.status,
  });

  final OrderProgressController controller = Get.find<OrderProgressController>();
  final TextEditingController completionController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final userType =  SharedPreferencesClass.getValue(AppConstants.profileType);

    return Column(
      children: [
        SizedBox(height: 10.h,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomContainer(
                    height: 32.h,
                    width: 32.w,
                    color: AppColors.primaryColor,
                    borderRadius: 16.r,
                    padding: EdgeInsets.zero,
                    child: Center(child: SvgPicture.asset(AppImages.progressCheck, height: 20.h, width: 20.w,)),
                  ),
                  CustomContainer(
                    height: 20.h,
                    width: 4.w,
                    color: Color(0xff186BAE),
                  ),
                  CustomContainer(
                    height: 32.h,
                    width: 32.w,
                    color: AppColors.primaryColor,
                    borderRadius: 16.r,
                    padding: EdgeInsets.zero,
                    child: Center(child: Text("2",style: TextStyle(color: Colors.white, fontSize: 14),)),
                  ),
                  CustomContainer(
                    height: 20.h,
                    width: 2.w,
                    color: Color(0xffe5e7eb),
                  ),
                  CustomContainer(
                    height: 32.h,
                    width: 32.w,
                    color: status == "completed"? Color(0xff186BAE) :  status == "completion_request"? Color(0xff186BAE) : Color(0xffe5e7eb),
                    borderRadius: 16.r,
                    padding: EdgeInsets.zero,
                    child: Center(child: Text("3",style: TextStyle(color: status == "completed"? Colors.white :  status == "completion_request"? Colors.white : Color(0xff99A1AF), fontSize: 14),)),
                  ),
                  CustomContainer(
                    height: 20.h,
                    width: 2.w,
                    color: Color(0xffe5e7eb),
                  ),
                  CustomContainer(
                    height: 32.h,
                    width: 32.w,
                    color: status == "completed"? Color(0xff186BAE) : Color(0xffe5e7eb),
                    borderRadius: 16.r,
                    padding: EdgeInsets.zero,
                    child: Center(child: Text("4",style: TextStyle(color: status == "completed"? Colors.white :  Color(0xff99A1AF), fontSize: 14),)),
                  ),
                ],
              ),
              SizedBox(width: 16.w,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 32.h,
                    child: Center(
                      child: Text(
                        "Order Started",
                        style: AppTextStyle.style(
                          color: AppColors.textColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h,),
                  SizedBox(
                    height: 32.h,
                    child: Center(
                      child: Text(
                        "Work in Progress",
                        style: AppTextStyle.style(
                          color: AppColors.textColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h,),
                  SizedBox(
                    height: 32.h,
                    child: Center(
                      child: Text(
                        "Request Completion",
                        style: AppTextStyle.style(
                          color: AppColors.textColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h,),
                  SizedBox(
                    height: 32.h,
                    child: Center(
                      child: Text(
                        "Completed",
                        style: AppTextStyle.style(
                          color: AppColors.textColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        userType.toString() == "contractor"? Obx(() => Column(
          children: [
            SizedBox(height: 10.h,),
            controller.isCompleteExpanded.value == false ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomElevatedButton(padding: EdgeInsets.zero ,text: "Send Order Completion Request", onPressed: () {
                controller.toggleCompleteExpanded();
              }),
            ) : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomContainer(
                borderRadius: 12,
                borderColor: Color(0xffDFE3E8),
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Completion Request",
                      style: AppTextStyle.style(
                        color: AppColors.textColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8.h,),
                    CustomTextField(
                      controller: completionController,
                      height: 80.h,
                      hintText: "Add a message to the customer...",
                    ),
                    SizedBox(height: 10.h,),
                    CustomElevatedButton(
                      height: 40.h,
                        padding: EdgeInsets.zero,
                        text: "Send Request", onPressed: () {}
                    ),
                    SizedBox(height: 10.h),
                    GestureDetector(
                      onTap: () {
                        controller.toggleCompleteExpanded();
                      },
                      child: CustomContainer(
                        height: 40.h,
                        borderRadius: 8,
                        padding: EdgeInsets.zero,
                        child: Center(
                          child:  Text(
                            "Cancel",
                            style: AppTextStyle.style(
                              color: AppColors.textColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        )) : SizedBox(),
        SizedBox(height: 16.h,),
      ],
    );
  }
}

