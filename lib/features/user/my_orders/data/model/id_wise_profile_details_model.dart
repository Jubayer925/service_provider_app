import 'dart:convert';

class IdWiseProfileDetailsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  IdWiseProfileDetailsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory IdWiseProfileDetailsModel.fromRawJson(String str) => IdWiseProfileDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory IdWiseProfileDetailsModel.fromJson(Map<String, dynamic> json) => IdWiseProfileDetailsModel(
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
  User? user;
  List<Rating>? ratings;
  double? averageRating;
  List<Skill>? skills;
  dynamic conversationId;

  Data({
    this.user,
    this.ratings,
    this.averageRating,
    this.skills,
    this.conversationId,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    ratings: json["ratings"] == null ? [] : List<Rating>.from(json["ratings"]!.map((x) => Rating.fromJson(x))),
    averageRating: json["average_rating"]?.toDouble(),
    skills: json["skills"] == null ? [] : List<Skill>.from(json["skills"]!.map((x) => Skill.fromJson(x))),
    conversationId: json["conversation_id"],
  );

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "ratings": ratings == null ? [] : List<dynamic>.from(ratings!.map((x) => x.toJson())),
    "average_rating": averageRating,
    "skills": skills == null ? [] : List<dynamic>.from(skills!.map((x) => x.toJson())),
    "conversation_id": conversationId,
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

class Skill {
  int? id;
  int? serviceId;
  String? categoryName;
  String? serviceName;
  dynamic createdBy;

  Skill({
    this.id,
    this.serviceId,
    this.categoryName,
    this.serviceName,
    this.createdBy,
  });

  factory Skill.fromRawJson(String str) => Skill.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Skill.fromJson(Map<String, dynamic> json) => Skill(
    id: json["id"],
    serviceId: json["service_id"],
    categoryName: json["category_name"],
    serviceName: json["service_name"],
    createdBy: json["created_by"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "service_id": serviceId,
    "category_name": categoryName,
    "service_name": serviceName,
    "created_by": createdBy,
  };
}

class User {
  int? id;
  int? uuid;
  String? firstName;
  String? lastName;
  String? email;
  dynamic avatar;
  String? role;
  dynamic bio;
  String? profileType;
  int? ordersCompleted;
  String? uploadStatus;
  String? verifyStatus;
  String? skillsAdded;
  String? createdAt;

  User({
    this.id,
    this.uuid,
    this.firstName,
    this.lastName,
    this.email,
    this.avatar,
    this.role,
    this.bio,
    this.profileType,
    this.ordersCompleted,
    this.uploadStatus,
    this.verifyStatus,
    this.skillsAdded,
    this.createdAt,
  });

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    uuid: json["uuid"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    avatar: json["avatar"],
    role: json["role"],
    bio: json["bio"],
    profileType: json["profile_type"],
    ordersCompleted: json["orders_completed"],
    uploadStatus: json["upload_status"],
    verifyStatus: json["verify_status"],
    skillsAdded: json["skills_added"],
    createdAt: json["created_at"],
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
    "orders_completed": ordersCompleted,
    "upload_status": uploadStatus,
    "verify_status": verifyStatus,
    "skills_added": skillsAdded,
    "created_at": createdAt,
  };
}
