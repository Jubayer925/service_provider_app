import 'dart:convert';

class PromotedPackagesModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  PromotedPackagesModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory PromotedPackagesModel.fromRawJson(String str) => PromotedPackagesModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PromotedPackagesModel.fromJson(Map<String, dynamic> json) => PromotedPackagesModel(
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
  String? name;
  String? description;
  double? price;
  int? durationDays;

  Datum({
    this.id,
    this.name,
    this.description,
    this.price,
    this.durationDays,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    price: json["price"]?.toDouble(),
    durationDays: json["duration_days"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "price": price,
    "duration_days": durationDays,
  };
}
