import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/user/user_home/controller/post_now_controller.dart';
import 'package:tapeit12/features/user/user_home/controller/user_home_controller.dart';
import 'package:tapeit12/features/user/user_home/view/screen/custom_post_screen.dart';
import 'package:tapeit12/features/user/user_home/view/screen/post_now_screen.dart';
import 'package:tapeit12/features/user/user_home/view/widget/upload_photo_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../bottom_nav/view/user_bottom_nav_screen.dart';
import '../widget/post_fields.dart';
import '../widget/post_success.dart';

class MainPostScreen extends StatelessWidget {
  static const String routeName = "/main_post_screen";
  MainPostScreen({super.key});

  final PostNowController controller = Get.find<PostNowController>();
  final UserHomeController homeController = Get.find<UserHomeController>();

  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController budgetController = TextEditingController();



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
          NormalAppBar(title: homeController.selectedCat.value.toString()),
          Expanded(child: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h,),
                PostNowSameText(
                  text: "Selected service*".tr,
                ),
                SizedBox(height: 8.h,),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 1,
                  itemBuilder: (context, index) {

                    return Padding(padding: EdgeInsets.only(bottom: 10), child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xffF9FAFB),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(width: 1, color: AppColors.primaryColor.withValues(alpha: 0.5),)
                      ),
                      child: Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12), child: Row(
                        children: [
                           Expanded(child: Text(
                             homeController.serviceName.toString(),
                             style: AppTextStyle.style(
                                 fontSize: 14.sp,
                                 fontWeight: FontWeight.w400,
                                 color: AppColors.subtitleColor),
                           ),),
                          SizedBox(width: 9.w,),
                          Text(
                            "${homeController.totalSpecialist.toString()} specialist",
                            style: AppTextStyle.style(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.subtitleColor),
                          ),
                        ],
                      ),),
                    ),);
                  },
                ),

                SizedBox(height: 10.h,),
                PostFields(
                    descriptionController: descriptionController,
                    budgetController: budgetController,
                    fromController: fromController,
                    toController: toController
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
                GestureDetector(
                  onTap: () {
                    Get.toNamed(CustomPostScreen.routeName);
                  },
                  child: CustomContainer(
                    height: 48.h,
                    padding: EdgeInsets.zero,
                    borderColor: AppColors.primaryColor.withValues(alpha: 0.4),
                    borderRadius: 8,
                    child: Center(
                      child: Text(
                        "Not sure?".tr,
                        style: AppTextStyle.style(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textColor),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h,),
                Obx(() { return CustomElevatedButton(
                    child: homeController.isPlaceOrderLoading.value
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


                      bool success = await  homeController.placeOrderInfo(
                          context: context,
                          serviceId: homeController.selectedServiceId.value.toString(),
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
                // CustomElevatedButton(text: "Post", onPressed: () {
                //   showDialog(
                //     context: context,
                //     builder: (context) => PostSuccessDialogue(
                //       onLogin: () {
                //
                //       },
                //     ),
                //   );
                // }),
                SizedBox(height: 16.h,),
              ],
            ),),
          ))
        ],
      )),
    );
  }
}

