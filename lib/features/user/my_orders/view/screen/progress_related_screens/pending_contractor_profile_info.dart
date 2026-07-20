import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_container.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/common/widgets/normal_app_bar.dart';
import 'package:tapeit12/features/user/my_orders/controller/my_order_controller.dart';
import 'package:tapeit12/features/user/my_orders/controller/others_profile_controller.dart';
import 'package:tapeit12/features/user/profile/widget/profile_shimmer.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';
import 'package:tapeit12/util/app_images/app_images.dart';
import '../../../../../../util/text_style/app_text_style.dart';
import '../../../../../message/controller/chat_controller.dart';
import '../../../../../message/view/screen/inbox_screen.dart';
import '../../../../../user_type_controller/user_type_controller.dart';
import '../../widget/member_order_completed.dart';


class PendingContractorProfileInfo extends StatelessWidget {
  static const routeName = "/pendingContractorProfileInfo";

  PendingContractorProfileInfo({super.key});
  final UserTypeController userTypeController = Get.find<UserTypeController>();
  final OthersProfileController othersProfileController = Get.find<OthersProfileController>();
  final MyOrderController myOrderController = Get.find<MyOrderController>();
  final ChatController chatController = Get.find<ChatController>();

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Obx(() {
        if(othersProfileController.idWiseProfileModel.value == true) {
          return ProfileShimmer();
        }

        final data = othersProfileController.idWiseProfileModel.value;
        final skills = data?.data?.skills;

        String skillNames = (skills != null && skills.isNotEmpty)
            ? skills.map((skill) => skill.serviceName).join(", ")
            : "";
        // final createdAt = data?.data?.bids?.createdAt;
        //
        // String memberSince = "";
        // if (createdAt != null) {
        //   memberSince = DateFormat('MMMM yyyy').format(createdAt);
        // }

        return Column(
          children: [
            NormalAppBar(title: userTypeController.userType.value.toString() == "contractor"? "Customer profile".tr : "Provider Profile".tr),
            Expanded(child: SingleChildScrollView(
              child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            ClipOval(
                              child: CustomNetworkImage(imageUrl:  data?.data?.user?.avatar?.toString()??"", height: 100.h, width: 100.w,),
                            ),
                            SizedBox(height: 10.h,),
                            Text(
                              "${data?.data?.user?.firstName} ${data?.data?.user?.lastName}",
                              style: AppTextStyle.style(
                                color: AppColors.textColor,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 2.h,),
                            userTypeController.userType.value.toString() == "contractor"? SizedBox() : Text(
                              "${"Specialist in:".tr} $skillNames",
                              textAlign: TextAlign.center,
                              style: AppTextStyle.style(
                                color: AppColors.subtitleColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: 2.h,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppImages.star, height: 14.h, width: 14.w,),
                                SizedBox(width: 4.w,),
                                Text(
                                  "${data?.data?.averageRating}",
                                  style: AppTextStyle.style(
                                    color: AppColors.primaryColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppImages.message, height: 14.h, width: 14.w,),
                                SizedBox(width: 4.w,),
                                GestureDetector(
                                  onTap: () {
                                    if(data?.data?.conversationId.toString() == "null") {
                                      chatController.otherName.value = "${data?.data?.user?.firstName} ${data?.data?.user?.lastName}";
                                      chatController.otherImage.value = data?.data?.user?.avatar?.toString()??"";
                                      chatController.conversationId.value = "";
                                      chatController.receiverId.value = data?.data?.user?.id?.toString()??"";

                                      //chatController.isDetailsLoading.value = true;
                                      //chatController.getConversationDetailsApi(data?.data?.conversationId.toString());
                                      //chatController.initializeSocket( chatController.conversationId.value, );
                                      Get.toNamed(InboxScreen.routeName);
                                    } else {
                                      chatController.otherName.value = "${data?.data?.user?.firstName} ${data?.data?.user?.lastName}";
                                      chatController.otherImage.value = data?.data?.user?.avatar?.toString()??"";
                                      chatController.conversationId.value = data?.data?.conversationId.toString()??"";
                                      chatController.receiverId.value = data?.data?.user?.id?.toString()??"";

                                      chatController.isDetailsLoading.value = true;
                                      chatController.getConversationDetailsApi(data?.data?.conversationId.toString());
                                      chatController.initializeSocket( chatController.conversationId.value, );
                                      Get.toNamed(InboxScreen.routeName);
                                    }
                                  },
                                  child: Text(
                                    "Send message".tr,
                                    style: AppTextStyle.style(
                                      color: AppColors.primaryColor,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 16.h,),
                  MemberAndCompleted(
                    memberSince: data?.data?.user?.createdAt?.toString()??"",
                    orderCompleted: data?.data?.user?.ordersCompleted?.toString()??"",
                  ),
                  SizedBox(height: 20.h,),
                  Text(
                    userTypeController.userType.value.toString() == "contractor"? "Reviews from providers".tr : "What other clients had to say".tr,
                    style: AppTextStyle.style(
                      color: AppColors.textColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 12.h,),
                  ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: data?.data?.ratings?.length??0,
                    itemBuilder: (context, index) {

                      final rvw = data?.data?.ratings?[index];
                      return Padding(padding: EdgeInsets.only(bottom: 12), child: CustomContainer(
                        borderRadius: 8,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipOval(
                                  child: CustomNetworkImage(imageUrl:  rvw?.reviewerAvatar.toString()??"", height: 40.h, width: 40.w,),
                                ),
                                SizedBox(width: 8.w,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${rvw?.reviewerFirstName} ${rvw?.reviewerLastName}",
                                      style: AppTextStyle.style(
                                        color: AppColors.textColor,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(height: 2.h,),
                                    Text(
                                      "${rvw?.reviewTime}",
                                      style: AppTextStyle.style(
                                        color: AppColors.subtitleColor,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                SvgPicture.asset(AppImages.star, height: 14.h, width: 14.w,),
                                Text(
                                  "${rvw?.rating?.toString()}",
                                  style: AppTextStyle.style(
                                    color: AppColors.primaryColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h,),
                            Text(
                              "“${rvw?.reviewMessage?.toString()??""}”",
                              textAlign: TextAlign.start,
                              style: AppTextStyle.style(
                                color: AppColors.subtitleColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),);
                    },
                  )


                ],
              ),),
            )),
          ],
        ) ;

      })

      ),
    );
  }
}

