import 'dart:convert';

class ProfileModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  ProfileModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory ProfileModel.fromRawJson(String str) => ProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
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
  Auth? auth;
  List<Rating>? ratings;

  Data({
    this.auth,
    this.ratings,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    auth: json["auth"] == null ? null : Auth.fromJson(json["auth"]),
    ratings: json["ratings"] == null ? [] : List<Rating>.from(json["ratings"]!.map((x) => Rating.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "auth": auth?.toJson(),
    "ratings": ratings == null ? [] : List<dynamic>.from(ratings!.map((x) => x.toJson())),
  };
}

class Auth {
  int? id;
  int? uuid;
  String? firstName;
  String? lastName;
  String? email;
  String? avatar;
  String? role;
  dynamic bio;
  String? profileType;
  String? verifyStatus;

  Auth({
    this.id,
    this.uuid,
    this.firstName,
    this.lastName,
    this.email,
    this.avatar,
    this.role,
    this.bio,
    this.profileType,
    this.verifyStatus,
  });

  factory Auth.fromRawJson(String str) => Auth.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Auth.fromJson(Map<String, dynamic> json) => Auth(
    id: json["id"],
    uuid: json["uuid"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    avatar: json["avatar"],
    role: json["role"],
    bio: json["bio"],
    profileType: json["profile_type"],
    verifyStatus: json["verify_status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "uuid": uuid,
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "avatar": avatar,
    "role": role,
    "bio": bio,
    "profile_type": profileType,
    "verify_status": verifyStatus,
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

  Rating({
    this.id,
    this.reviewOf,
    this.orderId,
    this.rating,
    this.reviewMessage,
    this.reviewTime,
    this.createdBy,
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
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "review_of": reviewOf,
    "order_id": orderId,
    "rating": rating,
    "review_message": reviewMessage,
    "review_time": reviewTime?.toIso8601String(),
    "created_by": createdBy,
  };
}
