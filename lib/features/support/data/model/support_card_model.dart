import 'dart:convert';

class SupportCardModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;
  Pagination? pagination;

  SupportCardModel({
    this.status,
    this.message,
    this.code,
    this.data,
    this.pagination,
  });

  factory SupportCardModel.fromRawJson(String str) =>
      SupportCardModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SupportCardModel.fromJson(Map<String, dynamic> json) =>
      SupportCardModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(
            json["data"].map((x) => Datum.fromJson(x))),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "code": code,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "pagination": pagination?.toJson(),
  };
}

class Datum {
  int? id;
  String? supportId;
  String? subject;
  String? category;
  String? status;
  dynamic assignedTo;
  String? updatedAt;

  Datum({
    this.id,
    this.supportId,
    this.subject,
    this.category,
    this.status,
    this.assignedTo,
    this.updatedAt,
  });

  factory Datum.fromRawJson(String str) =>
      Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    supportId: json["support_id"],
    subject: json["subject"],
    category: json["category"],
    status: json["status"],
    assignedTo: json["assigned_to"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "support_id": supportId,
    "subject": subject,
    "category": category,
    "status": status,
    "assigned_to": assignedTo,
    "updated_at": updatedAt,
  };
}

class Pagination {
  int? total;
  int? currentPage;
  int? perPage;
  int? lastPage;
  int? from;
  int? to;

  Pagination({
    this.total,
    this.currentPage,
    this.perPage,
    this.lastPage,
    this.from,
    this.to,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    total: json["total"],
    currentPage: json["current_page"],
    perPage: json["per_page"],
    lastPage: json["last_page"],
    from: json["from"],
    to: json["to"],
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "current_page": currentPage,
    "per_page": perPage,
    "last_page": lastPage,
    "from": from,
    "to": to,
  };
}
