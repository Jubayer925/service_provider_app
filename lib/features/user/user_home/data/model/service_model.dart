import 'dart:convert';

/// ----------------------------
/// Service Model (API Wrapper)
/// ----------------------------
ServiceModel serviceModelFromJson(String str) =>
    ServiceModel.fromJson(json.decode(str));

String serviceModelToJson(ServiceModel data) =>
    json.encode(data.toJson());

class ServiceModel {
  final bool status;
  final String message;
  final int code;
  final List<Service> data;

  ServiceModel({
    required this.status,
    required this.message,
    required this.code,
    required this.data,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
      data: json['data'] == null
          ? []
          : List<Service>.from(
        json['data'].map((x) => Service.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'code': code,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

/// ----------------------------
/// Single Service Item Model
/// ----------------------------
class Service {
  final int id;
  final String name;
  final String logo;
  final bool isService;
  final int parentId;
  final int contractorCount;
  final String status;

  Service({
    required this.id,
    required this.name,
    required this.logo,
    required this.isService,
    required this.parentId,
    required this.contractorCount,
    required this.status,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      logo: json['logo'] ?? '',
      isService: json['is_service'] ?? false,
      parentId: json['parent_id'] ?? 0,
      contractorCount: json['contractor_count'] ?? 0,
      status: json['status'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'logo': logo,
      'is_service': isService,
      'parent_id': parentId,
      'contractor_count': contractorCount,
      'status': status,
    };
  }
}
