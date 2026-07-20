import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/cutstom_text_field2.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/contractor/home/controller/browse_service_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../user/my_orders/view/widget/order_card.dart';
import '../../controller/contractor_service_details_controller.dart';
import '../widget/shimmer/suggest_shimmer.dart';
import 'contractor_hom_service_details.dart';

class BrowseServiceScreen extends StatelessWidget {
  static const routeName = "/BrowseServiceScreen";

   BrowseServiceScreen({super.key});
  final BrowseServiceController controller = Get.find<BrowseServiceController>();
  final ContractorServiceDetailsController serviceDetailsController = Get.find<ContractorServiceDetailsController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          NormalAppBar(title: "Browse Services".tr),
          Expanded(child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(height: 16.h,),
                  Obx(() {
                      return CustomTextField(
                        hintText: "Search for services".tr,
                        controller: controller.searchController.value,
                        leftIcon: SvgPicture.asset(AppImages.searchIcon, height: 20.h, width: 20.w,),
                        rightIcon: SvgPicture.asset(AppImages.filterIcon, height: 20.h, width: 20.w,),
                        fieldColor: Color(0xffFAFAFA),
                        borderColor: Color(0xffECECEC),
                        height: 48.h,
                        onChanged: (value) {
                          if(value.isEmpty || value.length>=3) {
                            controller.getBrowseOrdersInfo(value.toString(), controller.selectedServiceId.toString());
                          }
                        },
                      );
                    }
                  ),
                  SizedBox(height: 20.h,),
                  Obx(() {
                    return controller.isBrowseLoading.value == true? ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return const SuggestedShimmer();
                      },
                    ) :  ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: controller.browseServiceModel.value?.data?.length??0,
                        itemBuilder: (context, index) {

                          final data = controller.browseServiceModel.value?.data?[index];
                          return OrderCard(
                              onClick: () {
                                serviceDetailsController.selectedOrderId.value = data?.id?.toString()??"";
                                serviceDetailsController.getServiceDetailsInfo(data?.id.toString()??"");
                                Get.toNamed(ContractorHomeServiceDetails.routeName);
                              },
                              budget: "\$${data?.budget?.toString()??""}",
                              title: data?.description?.toString()??"",
                              category: data?.categoryName?.toString()??"",
                              services: data?.serviceName?.toString()??"",
                              timeline: "${data?.timelineFrom.toString()??""} – ${data?.timelineTo.toString()??""}",
                            image: data?.attachments?.toString()??"",
                          );
                        },
                      );
                    }
                  )
            
                ],
              ),
            ),
          ))
        ],
      )),
    );
  }
}
