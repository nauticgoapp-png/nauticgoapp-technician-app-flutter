class ChatListingModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  ChatListingModel({
    this.success,
    this.statusCode,
    this.codeMessage,
    this.message,
    this.data,
  });

  ChatListingModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['success'] = success;
    json['statusCode'] = statusCode;
    json['codeMessage'] = codeMessage;
    json['message'] = message;
    if (data != null) {
      json['data'] = data!.toJson();
    }
    return json;
  }
}

class Data {
  List<Rooms>? rooms;
  Pagination? pagination;

  Data({this.rooms, this.pagination});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['rooms'] != null) {
      rooms = [];
      json['rooms'].forEach((v) {
        rooms!.add(Rooms.fromJson(v));
      });
    }
    pagination =
    json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (rooms != null) {
      json['rooms'] = rooms!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      json['pagination'] = pagination!.toJson();
    }
    return json;
  }
}

class Rooms {
  String? sId;
  TicketId? ticketId;
  dynamic isSOS;
  dynamic sosId;
  UserId? userId;
  String? adminId;
  TechnicianId? technicianId;
  String? roomType;
  String? name;
  String? createdByType;
  bool? isLive;
  bool? isActive;
  dynamic roomProfile;
  String? status;
  String? priority;
  dynamic escalatedAt;
  dynamic escalatedBy;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? lastMessage;
  String? lastMessageAt;

  Rooms({
    this.sId,
    this.ticketId,
    this.userId,
    this.isSOS,
    this.sosId,
    this.adminId,
    this.technicianId,
    this.roomType,
    this.name,
    this.createdByType,
    this.isLive,
    this.isActive,
    this.roomProfile,
    this.status,
    this.priority,
    this.escalatedAt,
    this.escalatedBy,
    this.createdAt,
    this.updatedAt,
    this.iV,
    this.lastMessage,
    this.lastMessageAt,
  });

  Rooms.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    isSOS = json['isSOS'];
    sosId = json['sosId'];
    ticketId = json['ticketId'] != null ? TicketId.fromJson(json['ticketId']) : null;
    userId = json['userId'] != null ? UserId.fromJson(json['userId']) : null;
    adminId = json['adminId'];
    technicianId = json['technicianId'] != null
        ? TechnicianId.fromJson(json['technicianId'])
        : null;
    roomType = json['roomType'];
    name = json['name'];
    createdByType = json['createdByType'];
    isLive = json['isLive'];
    isActive = json['isActive'];
    roomProfile = json['roomProfile'];
    status = json['status'];
    priority = json['priority'];
    escalatedAt = json['escalatedAt'];
    escalatedBy = json['escalatedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    lastMessage = json['lastMessage'];
    lastMessageAt = json['lastMessageAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['_id'] = sId;
    json['isSOS'] = isSOS;
    json['sosId'] = sosId;
    if (ticketId != null) {
      json['ticketId'] = ticketId!.toJson();
    }
    if (userId != null) {
      json['userId'] = userId!.toJson();
    }
    json['adminId'] = adminId;
    if (technicianId != null) {
      json['technicianId'] = technicianId!.toJson();
    }
    json['roomType'] = roomType;
    json['name'] = name;
    json['createdByType'] = createdByType;
    json['isLive'] = isLive;
    json['isActive'] = isActive;
    json['roomProfile'] = roomProfile;
    json['status'] = status;
    json['priority'] = priority;
    json['escalatedAt'] = escalatedAt;
    json['escalatedBy'] = escalatedBy;
    json['createdAt'] = createdAt;
    json['updatedAt'] = updatedAt;
    json['__v'] = iV;
    json['lastMessage'] = lastMessage;
    json['lastMessageAt'] = lastMessageAt;
    return json;
  }
}

class TicketId {
  String? sId;
  TicketDetails? ticketDetails;

  TicketId({this.sId, this.ticketDetails});

  TicketId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    ticketDetails = json['ticketDetails'] != null
        ? TicketDetails.fromJson(json['ticketDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['_id'] = sId;
    if (ticketDetails != null) {
      json['ticketDetails'] = ticketDetails!.toJson();
    }
    return json;
  }
}

class TicketDetails {
  String? name;
  String? code;

  TicketDetails({this.name, this.code});

  TicketDetails.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['name'] = name;
    json['code'] = code;
    return json;
  }
}

class UserId {
  String? sId;
  String? email;
  String? role;
  String? fullName;

  UserId({this.sId, this.email, this.role, this.fullName});

  UserId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    role = json['role'];
    fullName = json['fullname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['_id'] = sId;
    json['email'] = email;
    json['role'] = role;
    json['fullname'] = fullName;
    return json;
  }
}

class TechnicianId {
  String? sId;
  String? email;
  String? role;
  String? fullname;
  String? phoneNumber;

  TechnicianId({this.sId, this.email, this.role, this.fullname, this.phoneNumber});

  TechnicianId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    email = json['email'];
    role = json['role'];
    fullname = json['fullname'];
    phoneNumber = json['phoneNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['_id'] = sId;
    json['email'] = email;
    json['role'] = role;
    json['fullname'] = fullname;
    json['phoneNumber'] = phoneNumber;
    return json;
  }
}

class Pagination {
  int? total;
  int? page;
  int? limit;
  int? totalPages;

  Pagination({this.total, this.page, this.limit, this.totalPages});

  Pagination.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    page = json['page'];
    limit = json['limit'];
    totalPages = json['totalPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['total'] = total;
    json['page'] = page;
    json['limit'] = limit;
    json['totalPages'] = totalPages;
    return json;
  }
}
