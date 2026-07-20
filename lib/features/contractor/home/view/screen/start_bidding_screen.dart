import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/button/custom_elevated_button.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/contractor/home/controller/contractor_service_details_controller.dart';
import 'package:tapeit12/features/contractor/home/view/widget/add_bid_dialogue_box.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import '../../../../../util/text_style/app_text_style.dart';
import '../../../../user/my_orders/view/screen/progress_related_screens/bidding_history_screen.dart';
import '../../../../user/my_orders/view/widget/bids_users_card.dart';
import '../../../../user/my_orders/view/widget/shimmer/bidding_screen_shimmer.dart';

class StartBiddingScreen extends StatelessWidget {
  static const String routeName = "/start_bidding_screen";

   StartBiddingScreen({super.key});

  final ContractorServiceDetailsController controller = Get.find<ContractorServiceDetailsController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Column(
        children: [
          SizedBox(height: 40.h,),
          NormalAppBar(title: "Back".tr),
          Obx(() {
            if(controller.isBidderListLoading.value) {
              return Expanded(child: SingleChildScrollView(child: BiddingScreenShimmer()));
            }

            final data = controller.bidderListModel.value?.data;
              return Expanded(child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      SizedBox(height: 16.h,),
                      Row(
                        children: [
                          Text(
                            "Current asking bid price:".tr,
                            style: AppTextStyle.style(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textColor),
                          ),
                          Text(
                            " 530.00",
                            style: AppTextStyle.style(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primaryColor),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h,),
                      ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: data?.length??0,
                        itemBuilder: (context, index) {

                          final value = data?[index];
                          return Padding(padding: EdgeInsets.only(bottom: 10),
                              child: BidsUsers(
                                image: value?.avatar?.toString()??"",
                                name: "${value?.firstName?.toString()??""} ${value?.lastName?.toString()??""}",
                                price: value?.bidAmount?.toString()??"",
                                time: formatBidTime(value?.bidTime.toString() ??""),
                                id: "",
                                bidId: "",
                              )
                          );
                        },
                      )
                    ],
                  ),
                ),
              ));
            }
          ),


          Container(
            height: 112.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD4D4D4).withValues(alpha: 0.19),
                  offset: const Offset(0, -4),
                  blurRadius: 6,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Padding(padding: EdgeInsets.all(16), child: Column(
            children: [
              CustomElevatedButton(text: "Add your bid price".tr, onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AddBidDialogueBox(
                    controller: controller,
                  ),
                );
              })
            ],
          ),),)
        ],
      ),
    );
  }
}
