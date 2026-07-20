import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/common/widgets/user_app_bar.dart';
import 'package:tapeit12/features/user/user_home/controller/user_home_controller.dart';
import 'package:tapeit12/features/user/user_home/view/screen/main_post_screen.dart';
import 'package:tapeit12/features/user/user_home/view/widget/shimmer/user_home_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../drawer/drawer_screen.dart';
import '../widget/grid_items.dart';
import '../widget/home_same_title_text.dart';
import '../widget/new_post_card.dart';

class UserHomeScreen extends GetView<UserHomeController> {
  static const String routeName = "/user_home_screen";

   UserHomeScreen({super.key});

  // @override
  // final UserHomeController controller = Get.find<UserHomeController>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: UserCustomDrawer(),
      backgroundColor: Color(0xffF4F0FE),
      body: SafeArea(child: Column(children: [
        UserAppBar(isUserHome: true,),
        Expanded(child: SingleChildScrollView(
          child: Obx(() {
            return controller.isCatLoading.value == true? UserHomeShimmer() :

          Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h,),
              NewPostCard(),
              //SizedBox(height: 20.h,),
              // PostNowCard(),
              SizedBox(height: 20.h,),
              HomeSameTitleText(
                blackText: "Categories".tr,
                blueText: "",
              ),
              SizedBox(height: 12.h,),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.homeCategoriesModel.value?.data.length??0,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (context, index) {
                  final item = controller.homeCategoriesModel.value?.data[index];

                  return CategoryGridItem(
                    id: item?.id.toString()??"",
                    controller: controller,
                    title: item?.name.toString()??"",
                    icon: item?.logo?.toString()??"",
                    iconFill: item?.logo?.toString()??"",
                  );
                },
              ),

              SizedBox(height: 20.h,),
              HomeSameTitleText(
                blackText: "Quick access of best services on".tr,
                blueText: " Servipro",
              ),
              SizedBox(height: 12.h,),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: controller.serviceModel.value?.data.length??0,
                itemBuilder: (context, index) {

                  final item = controller.serviceModel.value?.data[index];
                  return Padding(padding: EdgeInsets.only(bottom: 10), child: GestureDetector(
                    onTap: () {
                      Get.toNamed(MainPostScreen.routeName);
                      controller.serviceName.value = item?.name.toString()??"" ;
                      controller.selectedServiceId.value = item?.id.toString()??"" ;
                    },
                    child: Container(
                      height: 80.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xff58abdf).withValues(alpha: 0.2),
                              //offset: const Offset(6, 6),
                              blurRadius: 8,
                              spreadRadius: 0,
                            ),
                          ],
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(width: 1, color: Color(0xffDFE3E8))
                      ),
                      child: Padding(padding: EdgeInsets.all(16), child: Row(
                        children: [
                          Container(
                            height: double.infinity,
                            width: 48.w,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(12.r),
                              //border: Border.all(width: 0, color: AppColors.primaryColor)
                            ),
                            child: Center(
                              child: CustomNetworkImage(imageUrl: item?.logo.toString()??"", height: double.infinity, width: double.infinity, fit: BoxFit.cover, borderRadius: 12.r,),
                            ),
                          ),
                          SizedBox(width: 8.w,),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                    item?.name.toString() ??"",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyle.style(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.textColor),
                                  ),
                                ),
                                SizedBox(height: 4.h,),
                                Text(
                                  "${item?.contractorCount.toString()??"0"} Specialist Available",
                                  style: AppTextStyle.style(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.subtitleColor),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),),
                    ),
                  ),);
                },
              )
            ],
          ),);})
        ))
      ],)),
    );
  }
}



