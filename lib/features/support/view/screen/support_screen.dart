import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/support/controller/support_controller.dart';
import 'package:tapeit12/features/support/view/screen/new_support_screen.dart';
import 'package:tapeit12/features/support/view/screen/support_chat.dart';
import 'package:tapeit12/features/support/view/widget/faq.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../widget/new_support_button.dart';
import '../widget/shimmer_support_card.dart';
import '../widget/support_issue_card.dart';
import '../widget/support_tabs.dart';

class SupportScreen extends StatelessWidget {
  static const String routeName = "/support_screen";
  SupportScreen({super.key});

  final SupportController controller = Get.find<SupportController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Column(
        children: [
          NormalAppBar(title: "Support Center".tr,),
          Expanded(
              child: SingleChildScrollView(
                  child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 16.h,
                          ),
                          SvgPicture.asset(
                            AppImages.supportIcon,
                            height: 72.h,
                            width: 72.w,
                          ),
                          SizedBox(
                            height: 13.h,
                          ),
                          Text(
                            "Help & Support".tr,
                            style: AppTextStyle.style(
                              color: AppColors.textColor,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          Text(
                            "If you face any issues or have questions about your services, our support team is always ready to help you quickly!".tr,
                            textAlign: TextAlign.center,
                            style: AppTextStyle.style(
                              color: Color(0xff656565),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(
                            height: 22.h,
                          ),
                          SupportTabs(controller: controller),
                          SizedBox(
                            height: 20.h,
                          ),
                          Obx(() => Column(
                                children: [
                                  controller.selectedTab.value == "support"
                                      ? SizedBox(
                                          child: controller
                                                  .isSupportCardLoading.value
                                              ? const SupportCardShimmer()
                                              : ListView.builder(
                                                  padding: EdgeInsets.zero,
                                                  shrinkWrap: true,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  itemCount: controller.supportCardModel.value?.data?.length??0,
                                                  itemBuilder: (context, index) {

                                                    final value = controller.supportCardModel.value?.data?[index];

                                                    return SupportIssueCard(
                                                      status: value?.status.toString()?? "",
                                                      details: "",
                                                      subject: value?.subject?.toString()??"",
                                                      time: value?.updatedAt?.toString()??"",
                                                      topic: value?.category?.toString()??"",
                                                      totalMessage: "6 Messages",
                                                      onTap: () {
                                                        controller.selectedSupportChatId.value = value?.id?.toString()??"";
                                                        controller.getSupportsCardDetailsInfo(value?.id?.toString()??"");
                                                        Get.toNamed(SupportChat
                                                            .routeName);
                                                      },
                                                    );
                                                  },
                                                ),
                                        )
                                      : Faq(controller: controller,),
                                ],
                              )),
                          SizedBox(
                            height: 30.h,
                          ),
                          NewSupportButton(
                            onTap: () {
                              Get.toNamed(NewSupportScreen.routeName);
                            },
                          ),
                          SizedBox(
                            height: 20.h,
                          ),
                        ],
                      ))))
        ],
      )),
    );
  }
}
