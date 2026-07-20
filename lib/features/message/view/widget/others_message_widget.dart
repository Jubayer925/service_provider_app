import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tapeit12/common/widgets/custom_network_image.dart';
import 'package:tapeit12/features/message/controller/chat_controller.dart';
import '../../../../util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';

class OthersMessageWidget extends StatelessWidget {
  final BuildContext context;
  final String type;
  final String? offerId;
  final String? contractorId;
  final dynamic avatar;
  final dynamic offerStatus;
  final dynamic name;
  final dynamic message;
  final dynamic imageUrl;
  final dynamic description;
  final dynamic budget;
  final dynamic category;
  final dynamic timeline;
  final dynamic date;

   OthersMessageWidget({
    super.key,
    required this.avatar,
    required this.name,
    required this.message,
    required this.date,
    required this.type,
    this.imageUrl,
    this.description,
    this.budget,
    this.category,
    this.timeline,  this.offerId,  this.contractorId, required this.context, this.offerStatus,
  });

  final ChatController chatController = Get.find<ChatController>();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [

        /// Avatar
        ClipOval(
          child: CustomNetworkImage(
            imageUrl: avatar,
            height: 40.h,
            width: 40.w,
            fit: BoxFit.cover,
          ),
        ),

        SizedBox(width: 12.w),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Name
              Text(
                name,
                style: AppTextStyle.style(
                  color: const Color(0xff62748E),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),

              SizedBox(height: 6.h),

              /// Message Bubble
              Container(
                decoration: BoxDecoration(
                  color: type == "image" ? Colors.transparent : const Color(0xffF0F0F0),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(type == "image" ? 0 : 14),
                  child: _buildMessageContent(),
                ),
              ),

              SizedBox(height: 6.h),

              /// Date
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

        SizedBox(width: 60.w),
      ],
    );
  }

  Widget _buildMessageContent() {

    /// TEXT
    if (type == "text") {
      return Text(
        message ?? "",
        style: AppTextStyle.style(
          color: const Color(0xff101828),
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
      );
    }

    /// IMAGE
    if (type == "image") {
      return CustomNetworkImage(
        imageUrl: imageUrl,
        height: 200.h,
        width: 200.w,
      );
    }

    /// FILE
    if (type == "file") {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.insert_drive_file_rounded),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              message ?? "File",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }

    if(type == "completion_request") {
      return  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "✓ Completion Request",
            style: AppTextStyle.style(
              color: AppColors.primaryColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 4.h,),
          Container(height: 1.h, width: 200.w, color: Colors.white,),
          SizedBox(height: 4.h,),
          Text(
            message,
            style: AppTextStyle.style(
              color: AppColors.primaryColor,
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

          SizedBox(height: 10.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// ============= give revision order
              GestureDetector(
                onTap: () async {
                  chatController.isAcceptOrderLoading.value = true;
                  if (kDebugMode) {
                    print("conversation id is : ${chatController.conversationId}");
                    print("receiver id is : ${chatController.receiverId}");
                    print("orderId id is : ${chatController.orderId}");
                  }

                  final success = await chatController.sendMessageInfo(
                    conversationId: chatController.conversationId.toString(),
                    receiverId: chatController.receiverId.toString(),
                    orderId: chatController.orderId.toString(),
                    messageType: 'revision_request',
                    message: '',
                    offerId: '',
                  );
                  chatController.isAcceptOrderLoading.value = false;
                  if(success) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Revision Requested")));
                    chatController.getConversationDetailsApi(chatController.conversationId.value.toString());
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong")));
                  }
                },
                child: Obx( () {
                  if(chatController.isAcceptOrderLoading.value) {
                    return SizedBox(height: 24, width: 24, child: CircularProgressIndicator());
                  }

                  return Text(
                    "Request Revision" ,
                    style: AppTextStyle.style(
                      color: Color(0xFFFF0000),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  );
                }
                ),
              ),

              /// ============= accept complete order
              GestureDetector(
                onTap: () async {
                  chatController.isAcceptOrderLoading.value = true;
                  if (kDebugMode) {
                    print("conversation id is : ${chatController.conversationId}");
                    print("receiver id is : ${chatController.receiverId}");
                    print("orderId id is : ${chatController.orderId}");
                  }

                  final success = await chatController.sendMessageInfo(
                    conversationId: chatController.conversationId.toString(),
                    receiverId: chatController.receiverId.toString(),
                    orderId: chatController.orderId.toString(),
                    messageType: 'completed',
                    message: '',
                    offerId: '',
                  );
                  chatController.isAcceptOrderLoading.value = false;
                  if(success) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Order Accepted")));
                    chatController.getConversationDetailsApi(chatController.conversationId.value.toString());
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong")));
                  }
                },
                child: Obx( () {
                  if(chatController.isAcceptOrderLoading.value) {
                    return SizedBox(height: 24, width: 24, child: CircularProgressIndicator());
                  }

                  return Text(
                    "Accept" ,
                    style: AppTextStyle.style(
                      color: Color(0xD7008CDC),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }
                ),
              ),
            ],
          )
        ],
      );
    }

    if(type == "completed") {
      return Column(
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
      ) ;
    }

    if(type == "revision_request") {
      return  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Revision Request",
            style: AppTextStyle.style(
              color: AppColors.primaryColor,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 4.h,),
          Container(height: 1.h, width: 200.w, color: Colors.white,),
          SizedBox(height: 4.h,),
          Text(
            'Client Requested For Revision . Complete the order fully then deliver the order',
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyle.style(
              color: Color(0xfff8ac63),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      );
    }

    /// OFFER
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [

        Text(
          "Custom Offer",
          style: AppTextStyle.style(
            color: const Color(0xff101828),
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),

        SizedBox(height: 4.h),
        Container(height: 1.h, width: 200.w, color: Colors.black26),
        SizedBox(height: 6.h),

        Text(description ?? ""),
        SizedBox(height: 4.h),

        Text("Budget: $budget"),
        SizedBox(height: 4.h),

        Text("Category: $category"),
        SizedBox(height: 4.h),
        Text("Timeline: $timeline"),
        SizedBox(height: 4.h,),
        offerStatus == 'offer_sent'? Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            /// ============= reject order
            GestureDetector(
              onTap: () async {
                chatController.isRejectOfferLoading.value = true;
                  final success = await chatController.acceptCustomOfferInfo(offerId: offerId.toString(), contractorId: contractorId.toString(), status: "reject");
                chatController.isRejectOfferLoading.value = false;
                  if(success) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Offer rejected")));
                    chatController.getConversationDetailsApi(chatController.conversationId.value.toString());
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong")));
                  }
              },
              child: Obx( () {
                if(chatController.isRejectOfferLoading.value) {
                  return SizedBox(height: 24, width: 24, child: CircularProgressIndicator());
                }

                return Text(
                  "Reject Offer" ,
                  style: AppTextStyle.style(
                    color: Color(0xFFFF0000),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                );
              }
              ),
            ),


            /// ============= accept order
            GestureDetector(
              onTap: () async {
                chatController.isAcceptOfferLoading.value = true;
                  final success = await chatController.acceptCustomOfferInfo(offerId: offerId.toString(), contractorId: contractorId.toString(), status: "accept");
                chatController.isAcceptOfferLoading.value = false;
                  if(success) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Offer accepted")));
                    chatController.getConversationDetailsApi(chatController.conversationId.value.toString());
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong")));
                  }
              },
              child: Obx( () {
                if(chatController.isAcceptOfferLoading.value) {
                  return SizedBox(height: 24, width: 24, child: CircularProgressIndicator());
                }

                  return Text(
                    "Accept" ,
                    style: AppTextStyle.style(
                      color: Color(0xD7008CDC),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }
              ),
            ),
          ],
        ) :
        offerStatus == 'pending'? Text(
          "Offer Accepted" ,
          style: AppTextStyle.style(
            color: Color(0xD7008CDC),
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ) : Text(
          "Offer Cancelled" ,
          style: AppTextStyle.style(
            color: Color(0xFFFF0000),
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
        )
      ],
    );
  }
}
