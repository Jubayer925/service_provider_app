import 'dart:convert';

class ContractorServiceDetailsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  ContractorServiceDetailsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory ContractorServiceDetailsModel.fromRawJson(String str) =>
      ContractorServiceDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ContractorServiceDetailsModel.fromJson(Map<String, dynamic> json) =>
      ContractorServiceDetailsModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "code": code,
    "data": data?.toJson(),
  };
}

class Data {
  Orders? orders;
  List<Rating>? ratings;

  // 🔽 NEW FIELD
  bool? ratingSentByMe;

  Data({
    this.orders,
    this.ratings,
    this.ratingSentByMe,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    orders:
    json["orders"] == null ? null : Orders.fromJson(json["orders"]),
    ratings: json["ratings"] == null
        ? []
        : List<Rating>.from(
        json["ratings"]!.map((x) => Rating.fromJson(x))),
    ratingSentByMe: json["rating_sent_by_me"] ?? false, // 🔽 new field mapping
  );

  Map<String, dynamic> toJson() => {
    "orders": orders?.toJson(),
    "ratings": ratings == null
        ? []
        : List<dynamic>.from(ratings!.map((x) => x.toJson())),
    "rating_sent_by_me": ratingSentByMe, // 🔽 added new field
  };
}

class Orders {
  int? id;
  String? description;
  int? budget;
  String? timelineFrom;
  String? timelineTo;
  String? attachments;
  dynamic finalPrice;
  dynamic reviewRequestMessage;
  String? status;
  int? userId;
  String? firstName;
  String? lastName;
  String? email;
  dynamic avatar;
  String? categoryName;
  String? serviceName;
  dynamic askingBid;

  // 🔽 ADDED FIELD
  dynamic conversationId;

  Orders({
    this.id,
    this.description,
    this.budget,
    this.timelineFrom,
    this.timelineTo,
    this.attachments,
    this.finalPrice,
    this.reviewRequestMessage,
    this.status,
    this.userId,
    this.firstName,
    this.lastName,
    this.email,
    this.avatar,
    this.categoryName,
    this.serviceName,
    this.askingBid,
    this.conversationId, // 🔽 ADDED
  });

  factory Orders.fromRawJson(String str) =>
      Orders.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Orders.fromJson(Map<String, dynamic> json) => Orders(
    id: json["id"],
    description: json["description"],
    budget: json["budget"],
    timelineFrom: json["timeline_from"],
    timelineTo: json["timeline_to"],
    attachments: json["attachments"],
    finalPrice: json["final_price"],
    reviewRequestMessage: json["review_request_message"],
    status: json["status"],
    userId: json["user_id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    avatar: json["avatar"],
    categoryName: json["category_name"],
    serviceName: json["service_name"],
    askingBid: json["asking_bid"],

    // 🔽 MAPPING ADDED
    conversationId: json["conversation_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "description": description,
    "budget": budget,
    "timeline_from": timelineFrom,
    "timeline_to": timelineTo,
    "attachments": attachments,
    "final_price": finalPrice,
    "review_request_message": reviewRequestMessage,
    "status": status,
    "user_id": userId,
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "avatar": avatar,
    "category_name": categoryName,
    "service_name": serviceName,
    "asking_bid": askingBid,

    // 🔽 ADDED TO JSON
    "conversation_id": conversationId,
  };
}

class Rating {
  int? id;
  int? reviewOf;
  int? orderId;
  double? rating;
  String? reviewMessage;
  String? reviewTime;
  int? createdBy;
  String? reviewerFirstName;
  String? reviewerLastName;
  String? reviewerEmail;
  dynamic reviewerAvatar;
  String? reviewerProfileType;

  Rating({
    this.id,
    this.reviewOf,
    this.orderId,
    this.rating,
    this.reviewMessage,
    this.reviewTime,
    this.createdBy,
    this.reviewerFirstName,
    this.reviewerLastName,
    this.reviewerEmail,
    this.reviewerAvatar,
    this.reviewerProfileType,
  });

  factory Rating.fromRawJson(String str) => Rating.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
    id: json["id"],
    reviewOf: json["review_of"],
    orderId: json["order_id"],
    rating: json["rating"]?.toDouble(),
    reviewMessage: json["review_message"],
    reviewTime: json["review_time"],
    createdBy: json["created_by"],
    reviewerFirstName: json["reviewer_first_name"],
    reviewerLastName: json["reviewer_last_name"],
    reviewerEmail: json["reviewer_email"],
    reviewerAvatar: json["reviewer_avatar"],
    reviewerProfileType: json["reviewer_profile_type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "review_of": reviewOf,
    "order_id": orderId,
    "rating": rating,
    "review_message": reviewMessage,
    "review_time": reviewTime,
    "created_by": createdBy,
    "reviewer_first_name": reviewerFirstName,
    "reviewer_last_name": reviewerLastName,
    "reviewer_email": reviewerEmail,
    "reviewer_avatar": reviewerAvatar,
    "reviewer_profile_type": reviewerProfileType,
  };
}