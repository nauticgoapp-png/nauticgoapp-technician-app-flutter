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
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['statusCode'] = this.statusCode;
    data['codeMessage'] = this.codeMessage;
    data['message'] = this.message;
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
    json['readBy'] != null ? new ReadBy.fromJson(json['readBy']) : null;
    priority = json['priority'];
    linkUrl = json['linkUrl'];
    metadata = json['metadata'] != null
        ? new Metadata.fromJson(json['metadata'])
        : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['recipientType'] = this.recipientType;
    data['recipientId'] = this.recipientId;
    data['ticketId'] = this.ticketId;
    data['relatedChatRoomId'] = this.relatedChatRoomId;
    data['sosId'] = this.sosId;
    data['emergencyId'] = this.emergencyId;
    data['ticketStatus'] = this.ticketStatus;
    data['sosStatus'] = this.sosStatus;
    data['emergencyStatus'] = this.emergencyStatus;
    data['updatedByType'] = this.updatedByType;
    data['updatedById'] = this.updatedById;
    data['type'] = this.type;
    data['title'] = this.title;
    data['message'] = this.message;
    data['content'] = this.content;
    if (this.readBy != null) {
      data['readBy'] = this.readBy!.toJson();
    }
    data['priority'] = this.priority;
    data['linkUrl'] = this.linkUrl;
    if (this.metadata != null) {
      data['metadata'] = this.metadata!.toJson();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class ReadBy {
  Admin? admin;
  Admin? technician;
  Admin? user;

  ReadBy({this.admin, this.technician, this.user});

  ReadBy.fromJson(Map<String, dynamic> json) {
    admin = json['admin'] != null ? new Admin.fromJson(json['admin']) : null;
    technician = json['technician'] != null
        ? new Admin.fromJson(json['technician'])
        : null;
    user = json['user'] != null ? new Admin.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.admin != null) {
      data['admin'] = this.admin!.toJson();
    }
    if (this.technician != null) {
      data['technician'] = this.technician!.toJson();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isRead'] = this.isRead;
    data['readAt'] = this.readAt;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assignedBy'] = this.assignedBy;
    data['ticketName'] = this.ticketName;
    data['ticketCode'] = this.ticketCode;
    return data;
  }
}
