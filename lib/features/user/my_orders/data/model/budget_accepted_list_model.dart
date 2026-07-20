import 'dart:convert';

class BudgetAcceptedModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  BudgetAcceptedModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory BudgetAcceptedModel.fromRawJson(String str) =>
      BudgetAcceptedModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BudgetAcceptedModel.fromJson(Map<String, dynamic> json) =>
      BudgetAcceptedModel(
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
  int? bidderId;
  int? orderId;
  int? bidAmount;
  DateTime? bidTime;
  String? status;
  int? userId;
  String? firstName;
  String? lastName;

  /// New fields
  String? email;
  String? avatar;

  Datum({
    this.id,
    this.bidderId,
    this.orderId,
    this.bidAmount,
    this.bidTime,
    this.status,
    this.userId,
    this.firstName,
    this.lastName,
    this.email,
    this.avatar,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    bidderId: json["bidder_id"],
    orderId: json["order_id"],
    bidAmount: json["bid_amount"],
    bidTime: json["bid_time"] == null
        ? null
        : DateTime.parse(json["bid_time"]),
    status: json["status"],
    userId: json["user_id"],
    firstName: json["first_name"],
    lastName: json["last_name"],

    /// New fields mapping
    email: json["email"],
    avatar: json["avatar"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "bidder_id": bidderId,
    "order_id": orderId,
    "bid_amount": bidAmount,
    "bid_time": bidTime?.toIso8601String(),
    "status": status,
    "user_id": userId,
    "first_name": firstName,
    "last_name": lastName,

    /// New fields
    "email": email,
    "avatar": avatar,
  };
}
