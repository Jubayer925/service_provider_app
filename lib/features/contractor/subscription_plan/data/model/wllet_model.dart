import 'dart:convert';

class WalletModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  WalletModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory WalletModel.fromRawJson(String str) => WalletModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory WalletModel.fromJson(Map<String, dynamic> json) => WalletModel(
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
  int? id;
  int? balance;

  Data({
    this.id,
    this.balance,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    balance: json["balance"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "balance": balance,
  };
}
