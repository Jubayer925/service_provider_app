import 'dart:convert';

class ConversationDetailModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;
  Pagination? pagination;

  ConversationDetailModel({
    this.status,
    this.message,
    this.code,
    this.data,
    this.pagination,
  });

  factory ConversationDetailModel.fromRawJson(String str) =>
      ConversationDetailModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ConversationDetailModel.fromJson(Map<String, dynamic> json) =>
      ConversationDetailModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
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
  int? conversationId;
  bool? isMine;
  Sender? sender;
  String? type;
  Content? content;
  String? orderStatus;
  bool? isRead;
  DateTime? createdAt;
  String? createdAtHuman;

  Datum({
    this.id,
    this.conversationId,
    this.isMine,
    this.sender,
    this.type,
    this.content,
    this.orderStatus,
    this.isRead,
    this.createdAt,
    this.createdAtHuman,
  });

  factory Datum.fromJson(Map<String, dynamic> json) {
    // Safe handling of content field
    dynamic contentJson = json["content"];
    Content? contentObj;

    if (contentJson is Map<String, dynamic>) {
      contentObj = Content.fromJson(contentJson);
    } else {
      // If content is List (e.g., []) or null, keep null
      contentObj = null;
    }

    return Datum(
      id: json["id"],
      conversationId: json["conversation_id"],
      isMine: json["is_mine"],
      sender:
      json["sender"] == null ? null : Sender.fromJson(json["sender"]),
      type: json["type"],
      content: contentObj,
      orderStatus: json["order_status"],
      isRead: json["is_read"],
      createdAt: json["created_at"] == null
          ? null
          : DateTime.parse(json["created_at"]),
      createdAtHuman: json["created_at_human"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "conversation_id": conversationId,
    "is_mine": isMine,
    "sender": sender?.toJson(),
    "type": type,
    "content": content?.toJson(),
    "order_status": orderStatus,
    "is_read": isRead,
    "created_at": createdAt?.toIso8601String(),
    "created_at_human": createdAtHuman,
  };
}

class Content {
  String? text;
  String? systemMessage;
  String? imageUrl;
  String? fileUrl;
  String? fileName;
  OfferContent? offer;

  Content({
    this.text,
    this.systemMessage,
    this.imageUrl,
    this.fileUrl,
    this.fileName,
    this.offer,
  });

  factory Content.fromJson(Map<String, dynamic> json) => Content(
    text: json["text"],
    systemMessage: json["system_message"],
    imageUrl: json["image_url"],
    fileUrl: json["file_url"],
    fileName: json["file_name"],
    offer: json["offer_id"] != null ? OfferContent.fromJson(json) : null,
  );

  Map<String, dynamic> toJson() => {
    "text": text,
    "system_message": systemMessage,
    "image_url": imageUrl,
    "file_url": fileUrl,
    "file_name": fileName,
    ...?offer?.toJson(),
  };
}

class OfferContent {
  int? offerId;
  String? description;
  num? budget;
  DateTime? timelineFrom;
  DateTime? timelineTo;
  String? categoryName;
  String? serviceName;
  String? status;
  String? title;

  OfferContent({
    this.offerId,
    this.description,
    this.budget,
    this.timelineFrom,
    this.timelineTo,
    this.categoryName,
    this.serviceName,
    this.status,
    this.title,
  });

  factory OfferContent.fromJson(Map<String, dynamic> json) => OfferContent(
    offerId: json["offer_id"],
    description: json["description"],
    budget: json["budget"],
    timelineFrom: json["timeline_from"] == null
        ? null
        : DateTime.parse(json["timeline_from"]),
    timelineTo: json["timeline_to"] == null
        ? null
        : DateTime.parse(json["timeline_to"]),
    categoryName: json["category_name"],
    serviceName: json["service_name"],
    status: json["status"],
    title: json["title"],
  );

  Map<String, dynamic> toJson() => {
    "offer_id": offerId,
    "description": description,
    "budget": budget,
    "timeline_from": timelineFrom?.toIso8601String(),
    "timeline_to": timelineTo?.toIso8601String(),
    "category_name": categoryName,
    "service_name": serviceName,
    "status": status,
    "title": title,
  };
}

class Sender {
  int? id;
  String? name;
  dynamic avatar;

  Sender({this.id, this.name, this.avatar});

  factory Sender.fromJson(Map<String, dynamic> json) => Sender(
    id: json["id"],
    name: json["name"],
    avatar: json["avatar"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "avatar": avatar,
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