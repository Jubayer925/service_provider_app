import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_service_details_controller.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';

class AddBidDialogueBox extends StatelessWidget {

  final ContractorServiceDetailsController controller;
  AddBidDialogueBox({super.key, required this.controller,});
  final TextEditingController bidController = TextEditingController();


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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Bidding section".tr,
              style: AppTextStyle.style(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color:  AppColors.textColor ,
              ),
            ),
            SizedBox(height: 16.h,),
            Text(
              "Add your bid price".tr,
              style: AppTextStyle.style(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color:  AppColors.textColor ,
              ),
            ),
            SizedBox(height: 8.h,),
            CustomTextField(
              controller: bidController,
            ),
            SizedBox(height: 16.h,),
            Obx(() {
                return CustomElevatedButton(child: controller.isAddBidLoading.value
                    ? SizedBox(
                  height: 20.h,
                  width: 20.w,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ) :
                Text(
                  "Bid".tr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.style(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.whiteColor
                  ),
                ),
                    onPressed: () async {

                  if(bidController.text.isNotEmpty) {
                    final success = await controller.addBidInfo(controller.selectedOrderId.value.toString(), bidController.text);
                    Navigator.pop(context);
                    if(success)  {
                      controller.getBidderList(controller.selectedOrderId.value.toString());
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to add".tr,), backgroundColor: Colors.redAccent.withValues(alpha: 0.90),));
                    }
                  }

                });
              }
            )
          ],
        ),
      ),
    );
  }
}
