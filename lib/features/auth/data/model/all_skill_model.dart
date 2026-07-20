import 'dart:convert';

class AllServicesModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  AllServicesModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory AllServicesModel.fromRawJson(String str) => AllServicesModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AllServicesModel.fromJson(Map<String, dynamic> json) => AllServicesModel(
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
  String? logo;
  bool? isService;
  int? parentId;
  int? contractorCount;
  Status? status;
  UserHasSkill? userHasSkill;

  Datum({
    this.id,
    this.name,
    this.logo,
    this.isService,
    this.parentId,
    this.contractorCount,
    this.status,
    this.userHasSkill,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    logo: json["logo"],
    isService: json["is_service"],
    parentId: json["parent_id"],
    contractorCount: json["contractor_count"],
    status: statusValues.map[json["status"]]!,
    userHasSkill: userHasSkillValues.map[json["user_has_skill"]]!,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "logo": logo,
    "is_service": isService,
    "parent_id": parentId,
    "contractor_count": contractorCount,
    "status": statusValues.reverse[status],
    "user_has_skill": userHasSkillValues.reverse[userHasSkill],
  };
}

enum Status {
  ACTIVE
}

final statusValues = EnumValues({
  "active": Status.ACTIVE
});

enum UserHasSkill {
  NO,
  YES
}

final userHasSkillValues = EnumValues({
  "no": UserHasSkill.NO,
  "yes": UserHasSkill.YES
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
