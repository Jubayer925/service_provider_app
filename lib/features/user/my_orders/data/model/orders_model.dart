import 'dart:convert';

class OrdersModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  OrdersModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory OrdersModel.fromRawJson(String str) =>
      OrdersModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory OrdersModel.fromJson(Map<String, dynamic> json) => OrdersModel(
    status: json["status"],
    message: json["message"],
    code: json["code"],
    data: json["data"] == null
        ? []
        : List<Datum>.from(
        json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "code": code,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  int? id;
  int? userId;
  int? serviceId;
  String? description;
  int? budget;
  String? timelineFrom; // ✅ now String
  String? timelineTo;   // ✅ now String
  dynamic attachments;
  dynamic finalPrice;
  dynamic acceptedId;
  dynamic reviewRequestMessage;
  String? status;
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
    this.categoryName,
    this.serviceName,
  });

  factory Datum.fromRawJson(String str) =>
      Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    userId: json["user_id"],
    serviceId: json["service_id"],
    description: json["description"],
    budget: json["budget"],
    timelineFrom: json["timeline_from"], // ✅ String
    timelineTo: json["timeline_to"],     // ✅ String
    attachments: json["attachments"],
    finalPrice: json["final_price"],
    acceptedId: json["accepted_id"],
    reviewRequestMessage: json["review_request_message"],
    status: json["status"],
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
    "category_name": categoryName,
    "service_name": serviceName,
  };
}
