import 'dart:convert';

class ConversationListModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  ConversationListModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory ConversationListModel.fromRawJson(String str) => ConversationListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ConversationListModel.fromJson(Map<String, dynamic> json) => ConversationListModel(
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
  int? conversationId;
  String? type;
  Participant? participant;
  LastMessage? lastMessage;
  int? unreadCount;

  Datum({
    this.conversationId,
    this.type,
    this.participant,
    this.lastMessage,
    this.unreadCount,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    conversationId: json["conversation_id"],
    type: json["type"],
    participant: json["participant"] == null ? null : Participant.fromJson(json["participant"]),
    lastMessage: json["last_message"] == null ? null : LastMessage.fromJson(json["last_message"]),
    unreadCount: json["unread_count"],
  );

  Map<String, dynamic> toJson() => {
    "conversation_id": conversationId,
    "type": type,
    "participant": participant?.toJson(),
    "last_message": lastMessage?.toJson(),
    "unread_count": unreadCount,
  };
}

class LastMessage {
  int? id;
  String? preview;
  String? messageType;
  String? createdAt;

  LastMessage({
    this.id,
    this.preview,
    this.messageType,
    this.createdAt,
  });

  factory LastMessage.fromRawJson(String str) => LastMessage.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LastMessage.fromJson(Map<String, dynamic> json) => LastMessage(
    id: json["id"],
    preview: json["preview"],
    messageType: json["message_type"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "preview": preview,
    "message_type": messageType,
    "created_at": createdAt,
  };
}

class Participant {
  int? id;
  String? name;
  dynamic avatar;

  Participant({
    this.id,
    this.name,
    this.avatar,
  });

  factory Participant.fromRawJson(String str) => Participant.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Participant.fromJson(Map<String, dynamic> json) => Participant(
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
