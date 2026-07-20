import 'dart:convert';

/// ----------------------------
/// Category Model (API Wrapper)
/// ----------------------------
CategoryModel categoryModelFromJson(String str) =>
    CategoryModel.fromJson(json.decode(str));

String categoryModelToJson(CategoryModel data) =>
    json.encode(data.toJson());

class CategoryModel {
  final bool status;
  final String message;
  final int code;
  final List<Category> data;

  CategoryModel({
    required this.status,
    required this.message,
    required this.code,
    required this.data,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      code: json['code'] ?? 0,
      data: json['data'] == null
          ? []
          : List<Category>.from(
        json['data'].map((x) => Category.fromJson(x)),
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
/// Single Category Item Model
/// ----------------------------
class Category {
  final int id;
  final String name;
  final bool isService;
  final String status;

  // ✅ NEW FIELDS ADDED
  final String? logo;
  final int? contractorCount;

  Category({
    required this.id,
    required this.name,
    required this.isService,
    required this.status,

    // ✅ new
    this.logo,
    this.contractorCount,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      isService: json['is_service'] ?? false,
      status: json['status'] ?? '',

      // ✅ new mappings
      logo: json['logo'],
      contractorCount: json['contractor_count'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'is_service': isService,
      'status': status,

      // ✅ new
      'logo': logo,
      'contractor_count': contractorCount,
    };
  }
}
