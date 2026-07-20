import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_service_details_controller.dart';
import 'package:tapeit12/util/app_images/app_images.dart';

import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';

class CancelBidDialogueBox extends StatelessWidget {

   CancelBidDialogueBox({super.key,});

  final ContractorServiceDetailsController controller = Get.find<ContractorServiceDetailsController>();


  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(AppImages.cancelBidIcon, height: 100.h, width: 100.w,),
            SizedBox(height: 16.h,),
            Text(
              "Cancel Bid Confirmation".tr,
              style: AppTextStyle.style(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color:  AppColors.textColor ,
              ),
            ),
            SizedBox(height: 12.h,),
            Text(
              "Are you sure you want to cancel this bid? Once canceled, you won’t be able to edit it or earn from this order.".tr,
              style: AppTextStyle.style(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color:  AppColors.subtitleColor ,
              ),
            ),

            SizedBox(height: 30.h,),
            Row(
              children: [
                Expanded(child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: CustomContainer(
                    height: 48.h,
                    borderRadius: 8,
                    padding: EdgeInsets.zero,
                    color: Color(0xffF4F6F8),
                    child: Center(
                      child: Text(
                        "Cancel".tr,
                        style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color:  AppColors.textColor ,
                        ),
                      ),
                    ),
                  ),
                )),
                SizedBox(width: 16.w,),
                Expanded(child: Obx(() {
                    return CustomElevatedButton(
                      padding: EdgeInsets.zero,
                        child: controller.isEditBidLoading.value
                            ? SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        ) :
                        Text(
                          "Confirm".tr,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.style(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.whiteColor
                          ),
                        ),
                        onPressed: () async {
                        final success = await controller.editBidInfo(
                            {
                              "status": "cancelled"
                            }
                        );

                        if(success) {
                          Navigator.pop(context);
                          controller.getServiceDetailsInfo(controller.selectedOrderId.toString());
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Success".tr)));
                        } else {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed".tr)));
                        }
                        }
                    );
                  }
                ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
