import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/features/user/my_orders/controller/my_order_controller.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../../../util/text_style/app_text_style.dart';
import '../../controller/others_profile_controller.dart';
import '../screen/progress_related_screens/bidder_profile_info.dart';


class BidsUsers extends StatelessWidget {
  final String? orderId;
  final String id;
  final String bidId;
  final dynamic image;
  final String name;
  final String price;
  final String time;
   BidsUsers({
    super.key,required this.image, required this.name, required this.price, required this.time, required this.id, this.orderId, required this.bidId,
  });

  final OthersProfileController othersProfileController = Get.find<OthersProfileController>();
  final MyOrderController myOrderController = Get.find<MyOrderController>();


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        myOrderController.orderId.value = orderId.toString();
        myOrderController.userId.value = id.toString();
        myOrderController.amount.value = price.toString();

        Get.toNamed(BidderProfileInfo.routeName);
        othersProfileController.getOthersProfile(bidId);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: Color(0xffF4F6F8)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              ClipOval(
                child: CustomNetworkImage(imageUrl:  image, height: 48.h, width: 48.w,),
              ),
              SizedBox(width: 8.w,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyle.style(
                      color: AppColors.textColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "Bidding price: ".tr,
                        style: AppTextStyle.style(
                          color: AppColors.subtitleColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        price,
                        style: AppTextStyle.style(
                          color: AppColors.primaryColor,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(width: 4.w,),
              Expanded(
                child: Text(
                  time,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.style(
                    color: AppColors.subtitleColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}