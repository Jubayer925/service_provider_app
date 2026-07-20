import 'dart:convert';

class NotificationModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  NotificationModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory NotificationModel.fromRawJson(String str) => NotificationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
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
  String? id;
  int? notifiableId;
  DatumData? data;
  String? readAt;
  String? createdAt;

  Datum({
    this.id,
    this.notifiableId,
    this.data,
    this.readAt,
    this.createdAt,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    notifiableId: json["notifiable_id"],
    data: json["data"] == null ? null : DatumData.fromJson(json["data"]),
    readAt: json["read_at"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "notifiable_id": notifiableId,
    "data": data?.toJson(),
    "read_at": readAt,
    "created_at": createdAt,
  };
}

class DatumData {
  String? title;
  String? message;
  DataData? data;
  String? type;

  DatumData({
    this.title,
    this.message,
    this.data,
    this.type,
  });

  factory DatumData.fromRawJson(String str) => DatumData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DatumData.fromJson(Map<String, dynamic> json) => DatumData(
    title: json["title"],
    message: json["message"],
    data: json["data"] == null ? null : DataData.fromJson(json["data"]),
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "message": message,
    "data": data?.toJson(),
    "type": type,
  };
}

class DataData {
  int? id;
  String? firstName;
  String? lastName;

  DataData({
    this.id,
    this.firstName,
    this.lastName,
  });

  factory DataData.fromRawJson(String str) => DataData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DataData.fromJson(Map<String, dynamic> json) => DataData(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "last_name": lastName,
  };
}
