import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../controller/edit_profile_controller.dart';

class EditProfileScreen extends GetView<EditProfileController> {
  static const routeName = '/edit-profile';

   EditProfileScreen({super.key});

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    firstNameController.text = controller.profileModel.value?.data?.auth?.firstName.toString()??"";
    lastNameController.text = controller.profileModel.value?.data?.auth?.lastName.toString()??"";

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            NormalAppBar(title: "Edit Profile".tr, onTap: () {
              if (Get.isSnackbarOpen) {
                Get.closeCurrentSnackbar();
              }
              Navigator.pop(context);
            },
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h),

                    Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                ClipOval(
                                  child: controller.selectedImage.value != null
                                      ? Image.file(
                                    File(controller.selectedImage.value!.path),
                                    fit: BoxFit.cover,
                                    width: 100.w,
                                    height: 100.h,
                                  )
                                      : CustomNetworkImage(
                                    imageUrl: controller.profileModel.value?.data?.auth?.avatar ?? "",
                                    height: 100.h,
                                    width: 100.w,
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: -5,
                                  child: GestureDetector(
                                    onTap: () {
                                      _showPicker(context, controller);
                                    },
                                    child: SvgPicture.asset(
                                      AppImages.editPen,
                                      fit: BoxFit.cover,
                                      height: 30.h,
                                      width: 30.w,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h,),
                            Text(
                              'Change Photo'.tr,
                              style: AppTextStyle.style(
                                color: AppColors.subtitleColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    )),

                    // Rest of your UI untouched
                    SizedBox(height: 32.h),
                    Text(
                      'First Name'.tr,
                      style: AppTextStyle.style(
                        color: AppColors.textColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      height: 48.h,
                      controller: firstNameController,
                      hintText: "Alex",
                      leftIcon: SvgPicture.asset(
                        AppImages.fieldPerson,
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Last Name'.tr,
                      style: AppTextStyle.style(
                        color: AppColors.textColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      height: 48.h,
                      controller: lastNameController,
                      hintText: "Wolfram",
                      leftIcon: SvgPicture.asset(
                        AppImages.fieldPerson,
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    const Spacer(),
                    CustomElevatedButton(text: "Save Change".tr, onPressed: () async {

                      final currentContext = context;

                      final success =
                      await controller.editProfileInfo(
                        firstName: firstNameController.text.toString(),
                        email: controller.profileModel.value?.data?.auth?.email.toString()??"",
                        lastName: lastNameController.text.toString(),
                        image: controller.selectedImage.value,
                      );

                      if (success) {
                        // Show success snackbar
                        Get.snackbar(
                          'Success'.tr,
                          'Profile updated successfully'.tr,
                          duration: Duration(seconds: 2),
                        );

                        
                        controller.getProfile();
                        await Future.delayed(Duration(seconds: 1));

                        // Navigate back
                        if (currentContext.mounted) {
                          Navigator.pop(currentContext);
                        } else {
                          Get.back();
                        }
                      }
                      //
                    }),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPicker(BuildContext context, EditProfileController controller) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  controller.pickImage(ImageSource.gallery, isFront: true);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  controller.pickImage(ImageSource.camera, isFront: true);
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
