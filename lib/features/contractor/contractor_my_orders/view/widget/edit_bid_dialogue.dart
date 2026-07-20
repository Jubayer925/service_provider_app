import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import '../../../../../util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../home/controller/contractor_service_details_controller.dart';

class EditBidDialogueBox extends StatelessWidget {

   EditBidDialogueBox({super.key,});
  final TextEditingController bidController = TextEditingController();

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
              "Edit your bid price".tr,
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
                return CustomElevatedButton(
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
                    if(bidController.text.isNotEmpty) {
                      final success = await controller.editBidInfo(
                          {
                            "bid_amount" : bidController.text.toString(),
                            "status": ""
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
                  },
                );
              }
            )
          ],
        ),
      ),
    );
  }
}
