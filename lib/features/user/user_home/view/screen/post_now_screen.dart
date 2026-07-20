import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/user/user_home/controller/post_now_controller.dart';
import 'package:tapeit12/features/user/user_home/controller/user_home_controller.dart';
import 'package:tapeit12/features/user/user_home/view/screen/custom_post_screen.dart';
import 'package:tapeit12/features/user/user_home/view/widget/post_success.dart';
import 'package:tapeit12/features/user/user_home/view/widget/upload_photo_container.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../bottom_nav/view/user_bottom_nav_screen.dart';
import '../widget/category_dropdown.dart';
import '../widget/post_fields.dart';
import '../widget/service_deopdown.dart';
import '../widget/shimmer/user_home_shimmer.dart';

class PostNowScreen extends StatelessWidget {
  static const String routeName = "/post_now_screen";
   PostNowScreen({super.key});

  final PostNowController controller = Get.put(PostNowController());
  final UserHomeController userHomeController = Get.find<UserHomeController>();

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
          NormalAppBar(title: "Go Back".tr),
          Expanded(child: SingleChildScrollView(
            child: Obx( () {
              return userHomeController.isCatLoading.value == true? UserHomeShimmer() :
              Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20.h,),
                    PostNowSameText(
                      text: "Select categories*".tr,
                    ),
                    SizedBox(height: 8.h,),
                    CategoryDropdown(
                      selectedId: controller.selectedCategoryId,
                      categories: userHomeController.homeCategoriesModel.value!.data,
                      hintText: "Select Category".tr,
                      onChanged: (cat) {
                        userHomeController.getCatWiseServicesInfo(cat?.id.toString() ??"");
                        if (kDebugMode) {
                          print("Selected category name: ${cat?.name}");
                        }
                      },
                      borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
                    ),
                    SizedBox(height: 20.h,),
                    PostNowSameText(
                      text: "Select services*".tr,
                    ),
                    SizedBox(height: 8.h,),
                    Obx(() {
                      final services = userHomeController.serviceModel.value?.data;

                      if (services == null || services.isEmpty) {
                        return const SizedBox();
                      }

                      return ServiceDropdown(
                        selectedId: controller.selectedServiceId,
                        services: services,
                        hintText: "Select Service".tr,
                        onChanged: (service) {
                          if (kDebugMode) {
                            print("Selected service name: ${service?.name}");
                          }
                        },
                        borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
                      );
                    }
                    ),
                    SizedBox(height: 20.h,),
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
                        //borderColor: Color(0xffDFE3E8),
                        borderRadius: 8,
                        borderColor: AppColors.primaryColor.withValues(alpha: 0.5),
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

                          print(controller.selectedServiceId.value.toString());
                          print(descriptionController.text.toString());
                          print(budgetController.text.toString());
                          print(fromController.text.toString());
                          print(toController.text.toString());
                          print(controller.selectedImage.value);


                          bool success = await  userHomeController.placeOrderInfo(
                              context: context,
                              serviceId: controller.selectedServiceId.value.toString(),
                              description: descriptionController.text.toString(),
                              budget: budgetController.text.toString(),
                              timelineFrom: fromController.text.toString(),
                              timelineTo: toController.text.toString(),
                              attachments: controller.selectedImage.value
                          );

                          if(kDebugMode) {
                            print("attachment ====================== ${controller.selectedImage.value?.path}");
                          }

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
                ),);
              }
            ),
          ))
        ],
      )),
    );
  }
}

class PostNowSameText extends StatelessWidget {
  final String text;
  const PostNowSameText({
    super.key, required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyle.style(
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.textColor),
    );
  }
}
