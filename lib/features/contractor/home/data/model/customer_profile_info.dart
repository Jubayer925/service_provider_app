import 'dart:convert';

class CustomerProfileInfoModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  CustomerProfileInfoModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory CustomerProfileInfoModel.fromRawJson(String str) => CustomerProfileInfoModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CustomerProfileInfoModel.fromJson(Map<String, dynamic> json) => CustomerProfileInfoModel(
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
  Bids? bids;
  List<Rating>? ratings;
  double? averageRating;

  Data({
    this.bids,
    this.ratings,
    this.averageRating,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    bids: json["bids"] == null ? null : Bids.fromJson(json["bids"]),
    ratings: json["ratings"] == null ? [] : List<Rating>.from(json["ratings"]!.map((x) => Rating.fromJson(x))),
    averageRating: json["average_rating"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "bids": bids?.toJson(),
    "ratings": ratings == null ? [] : List<dynamic>.from(ratings!.map((x) => x.toJson())),
    "average_rating": averageRating,
  };
}

class Bids {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  dynamic avatar;
  String? role;
  dynamic address;
  int? ordersCompleted;
  int? orderId;
  int? bidAmount;
  DateTime? bidTime;
  String? status;
  DateTime? createdAt;

  Bids({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.avatar,
    this.role,
    this.address,
    this.ordersCompleted,
    this.orderId,
    this.bidAmount,
    this.bidTime,
    this.status,
    this.createdAt,
  });

  factory Bids.fromRawJson(String str) => Bids.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Bids.fromJson(Map<String, dynamic> json) => Bids(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    avatar: json["avatar"],
    role: json["role"],
    address: json["address"],
    ordersCompleted: json["orders_completed"],
    orderId: json["order_id"],
    bidAmount: json["bid_amount"],
    bidTime: json["bid_time"] == null ? null : DateTime.parse(json["bid_time"]),
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "avatar": avatar,
    "role": role,
    "address": address,
    "orders_completed": ordersCompleted,
    "order_id": orderId,
    "bid_amount": bidAmount,
    "bid_time": bidTime?.toIso8601String(),
    "status": status,
    "created_at": createdAt?.toIso8601String(),
  };
}

class Rating {
  int? id;
  int? reviewOf;
  int? orderId;
  double? rating;
  String? reviewMessage;
  DateTime? reviewTime;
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
    reviewTime: json["review_time"] == null ? null : DateTime.parse(json["review_time"]),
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
    "review_time": reviewTime?.toIso8601String(),
    "created_by": createdBy,
    "reviewer_first_name": reviewerFirstName,
    "reviewer_last_name": reviewerLastName,
    "reviewer_email": reviewerEmail,
    "reviewer_avatar": reviewerAvatar,
    "reviewer_profile_type": reviewerProfileType,
  };
}
