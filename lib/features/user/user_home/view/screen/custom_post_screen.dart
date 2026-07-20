import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/user/bottom_nav/view/user_bottom_nav_screen.dart';
import 'package:tapeit12/features/user/user_home/controller/post_now_controller.dart';
import 'package:tapeit12/features/user/user_home/controller/user_home_controller.dart';
import 'package:tapeit12/features/user/user_home/view/screen/post_now_screen.dart';
import 'package:tapeit12/features/user/user_home/view/widget/upload_photo_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../util/app_images/app_images.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../widget/post_success.dart';

class CustomPostScreen extends StatelessWidget {
  static const String routeName = "/custom_post_screen";
  CustomPostScreen({super.key});

  final UserHomeController userHomeController  = Get.find<UserHomeController>();
  final PostNowController controller = Get.find<PostNowController>();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController budgetController = TextEditingController();
  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          NormalAppBar(title: "Go Back".tr),
          Expanded(child: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h,),
                PostNowSameText(
                  text: "Description about service?".tr,
                ),
                SizedBox(height: 8.h,),
                CustomTextField(
                  height: 110.h,
                  hintText: "You can add some descriptions about the service...".tr,
                  controller: descriptionController,
                  borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
                  leftIcon: Column(
                    children: [
                      SvgPicture.asset(AppImages.fieldDescription, height: 36.h, width: 36.w,),
                      SizedBox(height: 66.h,)
                    ],
                  ),
                ),
                SizedBox(height: 20.h,),
                PostNowSameText(
                  text: "Your Budget*".tr,
                ),
                SizedBox(height: 8.h,),
                CustomTextField(
                  leftIcon:  SvgPicture.asset(AppImages.fieldPrice, height: 36.h, width: 36.w,),
                  hintText: "Enter your budget".tr,
                  controller: budgetController,
                  borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
                ),
                SizedBox(height: 20.h,),
                PostNowSameText(
                  text: "Set timeline to receive your service*".tr,
                ),
                SizedBox(height: 8.h,),
                Row(
                  children: [
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "From".tr,
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textColor),
                        ),
                        SizedBox(height: 4.h,),
                        CustomTextField(
                          onTap: () async {
                            FocusScope.of(context).requestFocus(FocusNode());
                            DateTime now = DateTime.now();
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(now.year, now.month, now.day),
                              lastDate: DateTime(2100),
                            );
                            if (pickedDate != null) {
                              fromController.text =
                              "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                            }
                          },
                          hintText: "DD/MM/YYYY",
                          rightIcon: SvgPicture.asset(AppImages.fieldTime, height: 36.h, width: 36.w,),
                          read: true,
                          controller: fromController,
                          borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
                        )
                      ],
                    )),
                    SizedBox(width: 12.w,),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "To".tr,
                          style: AppTextStyle.style(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textColor),
                        ),
                        SizedBox(height: 4.h,),
                        CustomTextField(
                          onTap: () async {
                            FocusScope.of(context).requestFocus(FocusNode());
                            DateTime now = DateTime.now();
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(now.year, now.month, now.day),
                              lastDate: DateTime(2100),
                            );
                            if (pickedDate != null) {
                              toController.text =
                              "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                            }
                          },
                          hintText: "DD/MM/YYYY",
                          read: true,
                          controller: toController,
                          borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
                          rightIcon: SvgPicture.asset(AppImages.fieldTime, height: 36.h, width: 36.w,),
                        )
                      ],
                    )),
                  ],
                ),
                SizedBox(height: 20.h,),
                PostNowSameText(
                  text: "Image".tr,
                ),
                SizedBox(height: 8.h,),
                Obx(() => SizedBox(
                  child: controller.selectedImage.value == null? UploadPhotoContainer(
                    onTap: () {
                      _showPicker(context);
                    },
                  ) : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: GestureDetector(
                      onTap: () {
                        _showPicker(context);
                      },
                      child: Image.file(
                        File(controller.selectedImage.value!.path),
                        width: double.infinity,
                        height: 200.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ) ,
                )),
                SizedBox(height: 48.h,),
                Obx(() { return CustomElevatedButton(
                    child: userHomeController.isPlaceOrderLoading.value
                        ? SizedBox(
                      height: 20.h,
                      width: 20.w,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    ) :
                    Text(
                      "Post".tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.style(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.whiteColor
                      ),
                    ),
                    onPressed: () async {


                    bool success = await  userHomeController.placeOrderInfo(
                          context: context,
                          serviceId: "",
                          description: descriptionController.text.toString(),
                          budget: budgetController.text.toString(),
                          timelineFrom: fromController.text.toString(),
                          timelineTo: toController.text.toString(),
                        attachments: controller.selectedImage.value
                      );

                    if(success) {
                      showDialog(
                        context: context,
                        builder: (context) => PostSuccessDialogue(
                          onLogin: () {
                            Get.toNamed(UserBottomNavScreen.routeName);
                          },
                        ),
                      );
                    }

                    controller.selectedImage.value = null;

                    });}),
                SizedBox(height: 16.h,),
              ],
            ),),
          ))
        ],
      )),
    );
  }
}
