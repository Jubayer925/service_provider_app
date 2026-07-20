import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/util/app_colors/app_colors.dart';

import '../../../../util/text_style/app_text_style.dart';
import '../../controller/chat_controller.dart';

class MyMessageWidget extends StatelessWidget {
  final String type;
  final dynamic avatar;
  final dynamic offerId;
  final dynamic offerStatus;
  final dynamic contractorId;
  final dynamic name;
  final dynamic message;
  final dynamic imageUrl;
  final dynamic description;
  final dynamic budget;
  final dynamic category;
  final dynamic timeline;
  final dynamic date;
   MyMessageWidget({super.key,required this.avatar,required this.name,required this.message,required this.date, required this.type, this.imageUrl, this.description, this.budget, this.category, this.timeline, this.offerId, this.contractorId, this.offerStatus});

  final ChatController chatController = Get.find<ChatController>();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [

        SizedBox(width: 60.w,),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              "You",
              style: AppTextStyle.style(
                color: const Color(0xff62748E),
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 6.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: type.toString() == "text"? AppColors.primaryColor : type.toString() == "offer"? AppColors.primaryColor : type.toString() == "completion_request"? Color(0xff0B695A) : type.toString() == "revision_request"? Color(0xffFF6B35) : Colors.transparent,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(6),
                            bottomLeft: Radius.circular(15),
                            bottomRight: Radius.circular(15),
                          )
                        ),
                        child: Padding(padding: EdgeInsets.all(14),
                            child: type.toString() == "text"?  Text(
                          message,
                          style: AppTextStyle.style(
                            color: AppColors.whiteColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ) : type.toString() == "image"? CustomNetworkImage(imageUrl: imageUrl, height: 200.h, width: 200.w,) :
                            type.toString() == "completion_request"? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "✓ Completion Request",
                                  style: AppTextStyle.style(
                                    color: AppColors.whiteColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 4.h,),
                                Container(height: 1.h, width: 200.w, color: Colors.white,),
                                SizedBox(height: 4.h,),
                                Text(
                                  message,
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.style(
                                    color: AppColors.whiteColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 10.h,),
                                Text(
                                  '⚠️ If no response within 3 day the order will be auto completed',
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.style(
                                    color: Color(0xfff8ac63),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ) : type.toString() == "revision_request"? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "✓ Revision Request",
                                  style: AppTextStyle.style(
                                    color: AppColors.whiteColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 4.h,),
                                Container(height: 1.h, width: 200.w, color: Colors.white,),
                                SizedBox(height: 4.h,),
                                Text(
                                  "You have requested for a revision",
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.style(
                                    color: AppColors.whiteColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 10.h,),
                              ],
                            )
                                : type.toString() == "completed"? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "✓ Order Completed",
                                  style: AppTextStyle.style(
                                    color: AppColors.primaryGreenColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 4.h,),
                                Container(height: 1.h, width: 200.w, color: Colors.white,),
                                SizedBox(height: 4.h,),
                                Text(
                                  "This Order has been completed successfully",
                                  maxLines: 4,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyle.style(
                                    color: AppColors.primaryGreenColor,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 10.h,),
                              ],
                            )
                                :
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Custom Offer",
                                      style: AppTextStyle.style(
                                        color: AppColors.whiteColor,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 4.h,),
                                    Container(height: 1.h, width: 200.w, color: Colors.white,),
                                    SizedBox(height: 4.h,),
                                    Text(
                                      description,
                                      maxLines: 4,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyle.style(
                                        color: AppColors.whiteColor,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 4.h,),
                                    Text(
                                      "Budget: ${budget}",
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyle.style(
                                        color: AppColors.whiteColor,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 4.h,),
                                    Text(
                                      "Category: ${category}",
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyle.style(
                                        color: AppColors.whiteColor,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 4.h,),
                                    Text(
                                      "Timeline: ${timeline}",
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyle.style(
                                        color: AppColors.whiteColor,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),SizedBox(height: 4.h,),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        GestureDetector(
                                          onTap: offerStatus.toString() == 'offer_sent'? () async {
                                            chatController.isAcceptOfferLoading.value = true;
                                            final success = await chatController.acceptCustomOfferInfo(offerId: offerId.toString(), contractorId: contractorId.toString(), status: "cancel");
                                            chatController.isAcceptOfferLoading.value = false;
                                            if(success) {
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Offer Cancelled")));
                                              chatController.getConversationDetailsApi(chatController.conversationId.value.toString());
                                            } else {
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong")));
                                            }
                                          } : () {},
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(8.r),
                                            ),
                                            child: Padding(padding: EdgeInsets.all(6), child: Center(
                                              child: Obx( () {
                                                if(chatController.isAcceptOfferLoading.value) {
                                                  return SizedBox(height: 24, width: 24, child: CircularProgressIndicator());
                                                }

                                                return Text(
                                                  offerStatus.toString() == 'offer_sent'? "Cancel Offer?" : offerStatus.toString() == 'pending'? "Accepted" : "Cancelled" ,
                                                  style: AppTextStyle.style(
                                                    color: Color(0xD7008CDC),
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                );
                                              }
                                              ),
                                            ),),
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                )
                        ),
                      ),
                      SizedBox(height: 6.h,),
                      Text(
                        date,
                        style: AppTextStyle.style(
                          color: const Color(0xff62748E),
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ClipOval(child: CustomNetworkImage(imageUrl:  avatar, height: 40.h, width: 40.w,fit: BoxFit.cover,))
                  ],
                )
              ],
            ),
          ],
        )),
      ],
    );
  }
}
