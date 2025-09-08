class ChatRoomModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  ChatRoomModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  ChatRoomModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = success;
    data['statusCode'] = statusCode;
    data['codeMessage'] = codeMessage;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? roomId;
  List<Messages>? messages;
  Pagination? pagination;

  Data({this.roomId, this.messages, this.pagination});

  Data.fromJson(Map<String, dynamic> json) {
    roomId = json['roomId'];
    if (json['messages'] != null) {
      messages = [];
      json['messages'].forEach((v) {
        messages!.add(Messages.fromJson(v));
      });
    }
    pagination =
    json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['roomId'] = roomId;
    if (messages != null) {
      data['messages'] = messages!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class Messages {
  String? sId;
  String? chatRoomId;
  String? senderType;

  // ✅ Normalize senderId whether it's String or Map
  String? senderId;
  String? senderEmail;

  String? message;
  String? messageType;
  dynamic replyToMessageId;
  bool? isForwarded;
  bool? isDeleted;
  dynamic deletedBy;
  bool? isEdited;
  dynamic editedAt;
  List<dynamic>? attachments;
  List<dynamic>? readBy;
  List<dynamic>? reactions;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Messages(
      {this.sId,
        this.chatRoomId,
        this.senderType,
        this.senderId,
        this.senderEmail,
        this.message,
        this.messageType,
        this.replyToMessageId,
        this.isForwarded,
        this.isDeleted,
        this.deletedBy,
        this.isEdited,
        this.editedAt,
        this.attachments,
        this.readBy,
        this.reactions,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Messages.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    chatRoomId = json['chatRoomId'];
    senderType = json['senderType'];

    // ✅ Handle senderId as String or Map
    if (json['senderId'] is String) {
      senderId = json['senderId'];
    } else if (json['senderId'] is Map) {
      senderId = json['senderId']['_id'];
      senderEmail = json['senderId']['email'];
    }

    message = json['message'];
    messageType = json['messageType'];
    replyToMessageId = json['replyToMessageId'];
    isForwarded = json['isForwarded'];
    isDeleted = json['isDeleted'];
    deletedBy = json['deletedBy'];
    isEdited = json['isEdited'];
    editedAt = json['editedAt'];
    attachments = json['attachments'] ?? [];
    readBy = json['readBy'] ?? [];
    reactions = json['reactions'] ?? [];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['_id'] = sId;
    data['chatRoomId'] = chatRoomId;
    data['senderType'] = senderType;
    data['senderId'] = senderId;
    if (senderEmail != null) data['senderEmail'] = senderEmail;
    data['message'] = message;
    data['messageType'] = messageType;
    data['replyToMessageId'] = replyToMessageId;
    data['isForwarded'] = isForwarded;
    data['isDeleted'] = isDeleted;
    data['deletedBy'] = deletedBy;
    data['isEdited'] = isEdited;
    data['editedAt'] = editedAt;
    data['attachments'] = attachments ?? [];
    data['readBy'] = readBy ?? [];
    data['reactions'] = reactions ?? [];
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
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
    final Map<String, dynamic> data = {};
    data['total'] = total;
    data['page'] = page;
    data['limit'] = limit;
    data['totalPages'] = totalPages;
    return data;
  }
}



extension ChatRoomModelCopy on ChatRoomModel {
  ChatRoomModel copyWith({
    bool? success,
    int? statusCode,
    String? codeMessage,
    String? message,
    Data? data,
  }) {
    return ChatRoomModel(
      success: success ?? this.success,
      statusCode: statusCode ?? this.statusCode,
      codeMessage: codeMessage ?? this.codeMessage,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }
}

extension DataCopy on Data {
  Data copyWith({
    String? roomId,
    List<Messages>? messages,
    Pagination? pagination,
  }) {
    return Data(
      roomId: roomId ?? this.roomId,
      messages: messages ?? this.messages,
      pagination: pagination ?? this.pagination,
    );
  }
}


// class ChatRoomModel {
//   bool? success;
//   int? statusCode;
//   String? codeMessage;
//   String? message;
//   Data? data;
//
//   ChatRoomModel(
//       {this.success,
//         this.statusCode,
//         this.codeMessage,
//         this.message,
//         this.data});
//
//   ChatRoomModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     statusCode = json['statusCode'];
//     codeMessage = json['codeMessage'];
//     message = json['message'];
//     data = json['data'] != null ? Data.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['success'] = success;
//     data['statusCode'] = statusCode;
//     data['codeMessage'] = codeMessage;
//     data['message'] = message;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class Data {
//   String? roomId;
//   List<Messages>? messages;
//   Pagination? pagination;
//
//   Data({this.roomId, this.messages, this.pagination});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     roomId = json['roomId'];
//     if (json['messages'] != null) {
//       messages = <Messages>[];
//       json['messages'].forEach((v) {
//         messages!.add(Messages.fromJson(v));
//       });
//     }
//     pagination = json['pagination'] != null
//         ? Pagination.fromJson(json['pagination'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['roomId'] = roomId;
//     if (messages != null) {
//       data['messages'] = messages!.map((v) => v.toJson()).toList();
//     }
//     if (pagination != null) {
//       data['pagination'] = pagination!.toJson();
//     }
//     return data;
//   }
// }
//
// class Messages {
//   String? sId;
//   String? chatRoomId;
//   String? senderType;
//   String? senderId;
//   String? message;
//   String? messageType;
//   dynamic replyToMessageId;
//   bool? isForwarded;
//   bool? isDeleted;
//   dynamic deletedBy;
//   bool? isEdited;
//   dynamic editedAt;
//   List<dynamic>? attachments;
//   List<dynamic>? readBy;
//   List<dynamic>? reactions;
//   String? createdAt;
//   String? updatedAt;
//   int? iV;
//
//   Messages(
//       {this.sId,
//         this.chatRoomId,
//         this.senderType,
//         this.senderId,
//         this.message,
//         this.messageType,
//         this.replyToMessageId,
//         this.isForwarded,
//         this.isDeleted,
//         this.deletedBy,
//         this.isEdited,
//         this.editedAt,
//         this.attachments,
//         this.readBy,
//         this.reactions,
//         this.createdAt,
//         this.updatedAt,
//         this.iV});
//
//   Messages.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     chatRoomId = json['chatRoomId'];
//     senderType = json['senderType'];
//     senderId = json['senderId'];
//     message = json['message'];
//     messageType = json['messageType'];
//     replyToMessageId = json['replyToMessageId'];
//     isForwarded = json['isForwarded'];
//     isDeleted = json['isDeleted'];
//     deletedBy = json['deletedBy'];
//     isEdited = json['isEdited'];
//     editedAt = json['editedAt'];
//     // if (json['attachments'] != null) {
//     //   attachments = <Null>[];
//     //   json['attachments'].forEach((v) {
//     //     attachments!.add(new Null.fromJson(v));
//     //   });
//     // }
//     // if (json['readBy'] != null) {
//     //   readBy = <Null>[];
//     //   json['readBy'].forEach((v) {
//     //     readBy!.add(new Null.fromJson(v));
//     //   });
//     // }
//     // if (json['reactions'] != null) {
//     //   reactions = <Null>[];
//     //   json['reactions'].forEach((v) {
//     //     reactions!.add(new Null.fromJson(v));
//     //   });
//     // }
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['chatRoomId'] = chatRoomId;
//     data['senderType'] = senderType;
//     data['senderId'] = senderId;
//     data['message'] = message;
//     data['messageType'] = messageType;
//     data['replyToMessageId'] = replyToMessageId;
//     data['isForwarded'] = isForwarded;
//     data['isDeleted'] = isDeleted;
//     data['deletedBy'] = deletedBy;
//     data['isEdited'] = isEdited;
//     data['editedAt'] = editedAt;
//     // if (this.attachments != null) {
//     //   data['attachments'] = this.attachments!.map((v) => v.toJson()).toList();
//     // }
//     // if (this.readBy != null) {
//     //   data['readBy'] = this.readBy!.map((v) => v.toJson()).toList();
//     // }
//     // if (this.reactions != null) {
//     //   data['reactions'] = this.reactions!.map((v) => v.toJson()).toList();
//     // }
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = iV;
//     return data;
//   }
// }
//
// class Pagination {
//   int? total;
//   int? page;
//   int? limit;
//   int? totalPages;
//
//   Pagination({this.total, this.page, this.limit, this.totalPages});
//
//   Pagination.fromJson(Map<String, dynamic> json) {
//     total = json['total'];
//     page = json['page'];
//     limit = json['limit'];
//     totalPages = json['totalPages'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['total'] = total;
//     data['page'] = page;
//     data['limit'] = limit;
//     data['totalPages'] = totalPages;
//     return data;
//   }
// }



// ------- send message model


class SendModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  SendData? data;

  SendModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  SendModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? SendData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['statusCode'] = statusCode;
    data['codeMessage'] = codeMessage;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class SendData {
  String? chatRoomId;
  String? senderType;
  String? senderId;
  String? message;
  String? messageType;
  dynamic replyToMessageId;
  bool? isForwarded;
  bool? isDeleted;
  dynamic deletedBy;
  bool? isEdited;
  dynamic editedAt;
  String? sId;
  String? createdAt;
  String? updatedAt;
  int? iV;

  SendData(
      {this.chatRoomId,
        this.senderType,
        this.senderId,
        this.message,
        this.messageType,
        this.replyToMessageId,
        this.isForwarded,
        this.isDeleted,
        this.deletedBy,
        this.isEdited,
        this.editedAt,
        this.sId,
        this.createdAt,
        this.updatedAt,
        this.iV});

  SendData.fromJson(Map<String, dynamic> json) {
    chatRoomId = json['chatRoomId'];
    senderType = json['senderType'];
    senderId = json['senderId'];
    message = json['message'];
    messageType = json['messageType'];
    replyToMessageId = json['replyToMessageId'];
    isForwarded = json['isForwarded'];
    isDeleted = json['isDeleted'];
    deletedBy = json['deletedBy'];
    isEdited = json['isEdited'];
    editedAt = json['editedAt'];
    sId = json['_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['chatRoomId'] = chatRoomId;
    data['senderType'] = senderType;
    data['senderId'] = senderId;
    data['message'] = message;
    data['messageType'] = messageType;
    data['replyToMessageId'] = replyToMessageId;
    data['isForwarded'] = isForwarded;
    data['isDeleted'] = isDeleted;
    data['deletedBy'] = deletedBy;
    data['isEdited'] = isEdited;
    data['editedAt'] = editedAt;
    data['_id'] = sId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
