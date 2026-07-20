import 'dart:convert';

class FaqModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  FaqModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory FaqModel.fromRawJson(String str) => FaqModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FaqModel.fromJson(Map<String, dynamic> json) => FaqModel(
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
  String? question;
  String? answer;
  String? status;
  int? createdBy;
  dynamic updatedBy;

  Datum({
    this.id,
    this.question,
    this.answer,
    this.status,
    this.createdBy,
    this.updatedBy,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    question: json["question"],
    answer: json["answer"],
    status: json["status"],
    createdBy: json["created_by"],
    updatedBy: json["updated_by"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "question": question,
    "answer": answer,
    "status": status,
    "created_by": createdBy,
    "updated_by": updatedBy,
  };
}
