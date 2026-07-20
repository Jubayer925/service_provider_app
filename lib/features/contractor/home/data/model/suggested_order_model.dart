import 'dart:convert';

class SuggestedOrdersModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  SuggestedOrdersModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory SuggestedOrdersModel.fromRawJson(String str) => SuggestedOrdersModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SuggestedOrdersModel.fromJson(Map<String, dynamic> json) => SuggestedOrdersModel(
    status: json["status"],
    message: json["message"],
    code: json["code"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "code": code,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  int? id;
  int? userId;
  int? serviceId;
  String? description;
  int? budget;

  String? timelineFrom;
  String? timelineTo;

  String? attachments;
  int? finalPrice;
  int? acceptedId;
  dynamic reviewRequestMessage;
  String? status;
  int? createdBy;

  String? categoryName;
  String? serviceName;

  Datum({
    this.id,
    this.userId,
    this.serviceId,
    this.description,
    this.budget,
    this.timelineFrom,
    this.timelineTo,
    this.attachments,
    this.finalPrice,
    this.acceptedId,
    this.reviewRequestMessage,
    this.status,
    this.createdBy,
    this.categoryName,
    this.serviceName,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    userId: json["user_id"],
    serviceId: json["service_id"],
    description: json["description"],
    budget: json["budget"],

    timelineFrom: json["timeline_from"],
    timelineTo: json["timeline_to"],

    attachments: json["attachments"],
    finalPrice: json["final_price"],
    acceptedId: json["accepted_id"],
    reviewRequestMessage: json["review_request_message"],
    status: json["status"],
    createdBy: json["created_by"],

    categoryName: json["category_name"],
    serviceName: json["service_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "service_id": serviceId,
    "description": description,
    "budget": budget,

    "timeline_from": timelineFrom,
    "timeline_to": timelineTo,

    "attachments": attachments,
    "final_price": finalPrice,
    "accepted_id": acceptedId,
    "review_request_message": reviewRequestMessage,
    "status": status,
    "created_by": createdBy,

    "category_name": categoryName,
    "service_name": serviceName,
  };
}

