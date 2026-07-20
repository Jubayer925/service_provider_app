import 'dart:convert';

class SupportCardDetailsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  SupportCardDetailsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory SupportCardDetailsModel.fromRawJson(String str) => SupportCardDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SupportCardDetailsModel.fromJson(Map<String, dynamic> json) => SupportCardDetailsModel(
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
  int? ticketId;
  String? ticketNo;
  String? subject;
  String? category;
  String? status;
  String? createdAt;
  String? updatedAt;
  List<Message>? messages;

  Data({
    this.ticketId,
    this.ticketNo,
    this.subject,
    this.category,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.messages,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    ticketId: json["ticket_id"],
    ticketNo: json["ticket_no"],
    subject: json["subject"],
    category: json["category"],
    status: json["status"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    messages: json["messages"] == null ? [] : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "ticket_id": ticketId,
    "ticket_no": ticketNo,
    "subject": subject,
    "category": category,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt,
    "messages": messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
  };
}

class Message {
  int? id;
  String? text;
  String? attachment;
  bool? isReply;
  bool? isRead;
  bool? isMine;
  String? createdAt;
  Sender? sender;

  Message({
    this.id,
    this.text,
    this.attachment,
    this.isReply,
    this.isRead,
    this.isMine,
    this.createdAt,
    this.sender,
  });

  factory Message.fromRawJson(String str) => Message.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    id: json["id"],
    text: json["text"],
    attachment: json["attachment"],
    isReply: json["is_reply"],
    isRead: json["is_read"],
    isMine: json["is_mine"],
    createdAt: json["created_at"],
    sender: json["sender"] == null ? null : Sender.fromJson(json["sender"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "text": text,
    "attachment": attachment,
    "is_reply": isReply,
    "is_read": isRead,
    "is_mine": isMine,
    "created_at": createdAt,
    "sender": sender?.toJson(),
  };
}

class Sender {
  int? id;
  String? name;
  String? role;

  Sender({
    this.id,
    this.name,
    this.role,
  });

  factory Sender.fromRawJson(String str) => Sender.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Sender.fromJson(Map<String, dynamic> json) => Sender(
    id: json["id"],
    name: json["name"],
    role: json["role"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "role": role,
  };
}
