import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/features/support/controller/support_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../common/widgets/custom_container.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';
 import '../../../user/user_home/view/screen/post_now_screen.dart';
import '../../../user/user_home/view/widget/dropdown.dart';
import 'package:image_picker/image_picker.dart';


class NewSupportScreen extends StatelessWidget {
  static const String routeName = "/new_support_screen";
   NewSupportScreen({super.key});

  final SupportController controller = Get.find<SupportController>();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController detailsController = TextEditingController();




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: SvgPicture.asset(AppImages.cross, height: 20.h, width: 20.w, ))
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "Start New Support Chat".tr,
                          style: AppTextStyle.style(
                            color: AppColors.textColor,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4.h,),
                        Text(
                          "Explain your problem clearly so our support team can guide you.".tr,
                          textAlign: TextAlign.center,
                          style: AppTextStyle.style(
                            color: Color(0xff717182),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(height: 32.h,),
              PostNowSameText(
                text: "Select topic*".tr,
              ),
              SizedBox(height: 8.h,),
              CustomDropdown(
                selectedValue: controller.selectedTopic,
                items: controller.topics,
                hintText: 'Select topic'.tr,
              ),
        
              SizedBox(height: 12.h,),
              PostNowSameText(
                text: "Subject Line*".tr,
              ),
              SizedBox(height: 8.h,),
              CustomTextField(
                hintText: "e.g, Refund for canceled order".tr,
                controller: subjectController,
              ),
        
              SizedBox(height: 12.h,),
              PostNowSameText(
                text: "Describe Your Issue*".tr,
              ),
              SizedBox(height: 8.h,),
              CustomTextField(
                height: 110.h,
                hintText: "Provide detailed information about your issue...".tr,
                controller: detailsController,
              ),
        
              SizedBox(height: 12.h,),
              PostNowSameText(
                text: "Upload Attachment (Optional)".tr,
              ),
              SizedBox(height: 8.h,),
              Obx(() => SizedBox(
                child: controller.selectedImage.value == null? SupportImageUpContainer(
                  onTap: () {
                    _showPicker(context);
                  },
                ) : ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: GestureDetector(
                    onTap: () {
                      _showPicker(context);
                    },
                    child: Image.file(
                      File(controller.selectedImage.value!.path),
                      width: double.infinity,
                      height: 140.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ) ,
              )),
        
        
              SizedBox(height: 32.h,),
              Obx(() { return CustomElevatedButton(
                  child: controller.isCardCreatingLoading.value
                      ? SizedBox(
                    height: 20.h,
                    width: 20.w,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  ) :
                  Text(
                    "Submit Request".tr,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.style(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.whiteColor
                    ),
                  ),
                  onPressed: () async {

                    if(controller.selectedTopic.value == "" || subjectController.text.isEmpty || detailsController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please fill all things".tr)));
                    } else {
                      if(kDebugMode) {
                        print(controller.selectedTopic.value);
                        print(subjectController.text);
                        print(detailsController.text);
                        print(controller.selectedImage.value);
                      }
                      final success = await controller.createNewCardInfo(topic: controller.selectedTopic.value.toString(), subject: subjectController.text.toString(), details: detailsController.text.toString(), image: controller.selectedImage.value);
                      if(success) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Success".tr)));
                        controller.selectedTopic.value = "";
                        controller.selectedImage.value = null;
                        controller.getSupportsCardInfo();
                        Get.back();
                      }
                    }

                  });}),

              // CustomElevatedButton(text: "Submit Request", onPressed: () {
              //
              //   if(controller.selectedTopic.value == "" || subjectController.text.isEmpty || detailsController.text.isEmpty) {
              //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please fill all things")));
              //   } else {
              //     if(kDebugMode) {
              //       print(controller.selectedTopic.value);
              //       print(subjectController.text);
              //       print(detailsController.text);
              //       print(controller.selectedImage.value);
              //     }
              //     controller.createNewCardInfo(topic: controller.selectedTopic.value.toString(), subject: subjectController.text.toString(), details: detailsController.text.toString(), image: controller.selectedImage.value);
              //   }
              //
              // }),
              SizedBox(height: 16.h,),
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: CustomContainer(
                  height: 48.h,
                  padding: EdgeInsets.zero,
                  borderColor: Color(0xffDFE3E8),
                  borderRadius: 8,
                  child: Center(
                    child: Text(
                      "Cancel".tr,
                      style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textColor),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      )),
    );
  }


  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title:  Text('Gallery'.tr),
                onTap: () {
                  controller.pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title:  Text('Camera'.tr),
                onTap: () {
                  controller.pickImage(ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

}

class SupportImageUpContainer extends StatelessWidget {
  final VoidCallback onTap;
  const SupportImageUpContainer({
    super.key, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomContainer(
        height: 140.h,
        width: double.infinity,
        borderRadius: 8,
        color: Colors.transparent,
        child: Column(
          children: [
            SvgPicture.asset(AppImages.uploadIcon, height: 32.h, width: 32.w,),
            SizedBox(height: 8.h,),
            Text(
              "Add screenshot, image, or document".tr,
              style: AppTextStyle.style(
                color: Color(0xff919191),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),

            ),
            Text(
              "Max file size: 10 MB".tr,
              style: AppTextStyle.style(
                color: Color(0xff919191),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),

            ),
          ],
        ),
      ),
    );
  }
}
