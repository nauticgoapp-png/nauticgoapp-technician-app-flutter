class NotificationLogModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  List<Data>? data;

  NotificationLogModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  NotificationLogModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['statusCode'] = statusCode;
    data['codeMessage'] = codeMessage;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? recipientType;
  String? recipientId;
  String? ticketId;
  dynamic relatedChatRoomId;
  dynamic sosId;
  dynamic emergencyId;
  dynamic ticketStatus;
  dynamic sosStatus;
  dynamic emergencyStatus;
  dynamic updatedByType;
  dynamic updatedById;
  String? type;
  String? title;
  String? message;
  dynamic content;
  ReadBy? readBy;
  String? priority;
  dynamic linkUrl;
  Metadata? metadata;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Data(
      {this.sId,
        this.recipientType,
        this.recipientId,
        this.ticketId,
        this.relatedChatRoomId,
        this.sosId,
        this.emergencyId,
        this.ticketStatus,
        this.sosStatus,
        this.emergencyStatus,
        this.updatedByType,
        this.updatedById,
        this.type,
        this.title,
        this.message,
        this.content,
        this.readBy,
        this.priority,
        this.linkUrl,
        this.metadata,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    recipientType = json['recipientType'];
    recipientId = json['recipientId'];
    ticketId = json['ticketId'];
    relatedChatRoomId = json['relatedChatRoomId'];
    sosId = json['sosId'];
    emergencyId = json['emergencyId'];
    ticketStatus = json['ticketStatus'];
    sosStatus = json['sosStatus'];
    emergencyStatus = json['emergencyStatus'];
    updatedByType = json['updatedByType'];
    updatedById = json['updatedById'];
    type = json['type'];
    title = json['title'];
    message = json['message'];
    content = json['content'];
    readBy =
    json['readBy'] != null ? ReadBy.fromJson(json['readBy']) : null;
    priority = json['priority'];
    linkUrl = json['linkUrl'];
    metadata = json['metadata'] != null
        ? Metadata.fromJson(json['metadata'])
        : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['recipientType'] = recipientType;
    data['recipientId'] = recipientId;
    data['ticketId'] = ticketId;
    data['relatedChatRoomId'] = relatedChatRoomId;
    data['sosId'] = sosId;
    data['emergencyId'] = emergencyId;
    data['ticketStatus'] = ticketStatus;
    data['sosStatus'] = sosStatus;
    data['emergencyStatus'] = emergencyStatus;
    data['updatedByType'] = updatedByType;
    data['updatedById'] = updatedById;
    data['type'] = type;
    data['title'] = title;
    data['message'] = message;
    data['content'] = content;
    if (readBy != null) {
      data['readBy'] = readBy!.toJson();
    }
    data['priority'] = priority;
    data['linkUrl'] = linkUrl;
    if (metadata != null) {
      data['metadata'] = metadata!.toJson();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class ReadBy {
  Admin? admin;
  Admin? technician;
  Admin? user;

  ReadBy({this.admin, this.technician, this.user});

  ReadBy.fromJson(Map<String, dynamic> json) {
    admin = json['admin'] != null ? Admin.fromJson(json['admin']) : null;
    technician = json['technician'] != null
        ? Admin.fromJson(json['technician'])
        : null;
    user = json['user'] != null ? Admin.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (admin != null) {
      data['admin'] = admin!.toJson();
    }
    if (technician != null) {
      data['technician'] = technician!.toJson();
    }
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class Admin {
  bool? isRead;
  dynamic readAt;

  Admin({this.isRead, this.readAt});

  Admin.fromJson(Map<String, dynamic> json) {
    isRead = json['isRead'];
    readAt = json['readAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isRead'] = isRead;
    data['readAt'] = readAt;
    return data;
  }
}

class Metadata {
  String? assignedBy;
  String? ticketName;
  String? ticketCode;

  Metadata({this.assignedBy, this.ticketName, this.ticketCode});

  Metadata.fromJson(Map<String, dynamic> json) {
    assignedBy = json['assignedBy'];
    ticketName = json['ticketName'];
    ticketCode = json['ticketCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['assignedBy'] = assignedBy;
    data['ticketName'] = ticketName;
    data['ticketCode'] = ticketCode;
    return data;
  }
}
