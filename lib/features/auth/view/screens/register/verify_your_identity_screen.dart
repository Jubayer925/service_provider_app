import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/features/auth/controller/verify_identity_controller.dart';
import 'package:tapeit12/features/auth/view/screens/register/verification_under_review.dart';
import 'package:tapeit12/features/auth/view/widget/id_up_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../common/widgets/custom_container.dart';
import '../../../../../util/text_style/app_text_style.dart';

class VerifyYourIdentityScreen extends StatelessWidget {
  static const String routeName = '/verify_your_identity_screen';
   VerifyYourIdentityScreen({super.key});

  final VerifyIdentityController controller = Get.find<VerifyIdentityController>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20.h,
              ),
              GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: SvgPicture.asset(
                    AppImages.authBackIcon,
                    height: 32.h,
                    width: 32.w,
                  )),
              SizedBox(
                height: 24.h,
              ),
              Text(
                "Verify Your Identity".tr,
                style: AppTextStyle.style(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor),
              ),
              SizedBox(
                height: 4.h,
              ),
              Text(
                "Please upload your National ID card to complete verification".tr,
                style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.subtitleColor),
              ),
              SizedBox(
                height: 24.h,
              ),
              Text(
                "Front Side of ID Card".tr,
                style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor),
              ),
              SizedBox(
                height: 8.h,
              ),

              Obx(() => SizedBox(
                child: controller.selectedFrontImage.value == null? IdUploadContainer(
                  onTap: () {
                    _showPicker(context, isFront: true);
                  },
                ) : ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: GestureDetector(
                    onTap: () {
                      _showPicker(context, isFront: true);
                    },
                    child: Image.file(
                      File(controller.selectedFrontImage.value!.path),
                      width: double.infinity,
                      height: 140.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ) ,
              )),

              SizedBox(
                height: 24.h,
              ),
              Text(
                "Back Side of ID Card".tr,
                style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textColor),
              ),
              SizedBox(
                height: 8.h,
              ),

              Obx(() => SizedBox(
                child: controller.selectedBackImage.value == null? IdUploadContainer(
                  onTap: () {
                    _showPicker(context, isFront: false);
                  },
                ) : ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: GestureDetector(
                    onTap: () {
                      _showPicker(context, isFront: false);
                    },
                    child: Image.file(
                      File(controller.selectedBackImage.value!.path),
                      width: double.infinity,
                      height: 140.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ) ,
              )),

              SizedBox(height: 24.h,),
              CustomContainer(
                width: double.infinity,
                color: Color(0xffEFF6FF),
                borderRadius: 8,
                borderColor: Color(0xffBEDBFF),
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "📋 Important Information".tr,
                      style: AppTextStyle.style(fontSize: 16.sp,fontWeight: FontWeight.w500, color: Color(0xff1C398E)),
                    ),
                    SizedBox(height: 4.h,),
                    ImportantInfo(
                      title: "Your ID will be reviewed by our team".tr,
                    ),
                    SizedBox(height: 4.h,),
                    ImportantInfo(
                      title: "Verification may take up to 24 hours".tr,
                    ),
                    SizedBox(height: 4.h,),
                    ImportantInfo(
                      title: "Ensure all details are clearly visible".tr,
                    ),
                    SizedBox(height: 4.h,),
                    ImportantInfo(
                      title: "Your information will be kept secure and confidential".tr,
                    ),

                  ],
                )
              ),

              SizedBox(height: 32.h,),
              CustomElevatedButton(text: "Submit for Verification".tr, onPressed: () async {

                if(controller.selectedBackImage.value == null || controller.selectedFrontImage.value == null) {
                  Get.snackbar("Error".tr, "Please upload both images".tr,);
                  return;
                } else {
                  if(kDebugMode) {
                    print("Front Image Path: ${controller.selectedFrontImage.value!.path}");
                    print("Back Image Path: ${controller.selectedBackImage.value!.path}");

                  }

                  final success = await controller.uploadKycInfo(
                    front: controller.selectedFrontImage.value,
                    back: controller.selectedBackImage.value,
                  );

                  if(success) {
                    Get.toNamed(VerificationUnderReview.routeName);
                  }
                }
                //Get.toNamed(VerificationUnderReview.routeName);
              }),
              SizedBox(height: 20.h,),
            ],
          ),
        ),
      )),
    );
  }

  void _showPicker(BuildContext context, {required bool isFront}) {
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
                  controller.pickImage(ImageSource.gallery, isFront: isFront);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title:  Text('Camera'.tr),
                onTap: () {
                  controller.pickImage(ImageSource.camera, isFront: isFront);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }


}

class ImportantInfo extends StatelessWidget {
  final String title;
  const ImportantInfo({
    super.key, required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 6.w,),
        Container(
          height: 4.h,
          width: 4.w,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(2)
          ),
        ),
        SizedBox(width: 6.w,),
        Expanded(child: Text(
          title,
          style: AppTextStyle.style(fontSize: 14.sp,fontWeight: FontWeight.w400, color: Color(0xff1C398E).withValues(alpha: 0.8)),
        ),)
      ],
    );
  }
}
