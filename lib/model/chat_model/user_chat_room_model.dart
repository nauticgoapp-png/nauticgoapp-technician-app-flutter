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

class Messages {
  String? id;
  String? chatRoomId;
  String? senderType;

  String? senderId;
  String? senderEmail;

  String? message;
  String? messageType;
  MetaData? metadata;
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
      {this.id,
        this.chatRoomId,
        this.senderType,
        this.senderId,
        this.senderEmail,
        this.message,
        this.messageType,
        this.metadata,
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
    id = json['_id'];
    chatRoomId = json['chatRoomId'];
    senderType = json['senderType'];

    // ✅ Handle senderId as String or Map
    if (json['senderId'] is String) {
      senderId = json['senderId'];
    } else if (json['senderId'] is Map) {
      senderId = json['senderId']['_id'];
      senderEmail = json['senderId']['email'];
    }

    metadata = json['metadata'] != null ? MetaData.fromJson(json['metadata']) : null;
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
    data['_id'] = id;
    data['chatRoomId'] = chatRoomId;
    data['senderType'] = senderType;
    data['senderId'] = senderId;
    if (senderEmail != null) data['senderEmail'] = senderEmail;
    data['message'] = message;
    data['messageType'] = messageType;
    if (metadata != null) data['metadata'] = metadata!.toJson();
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
extension MessagesCopy on Messages {
  Messages copyWith({
    String? id,
    String? chatRoomId,
    String? senderType,
    String? senderId,
    String? senderEmail,
    String? message,
    String? messageType,
    MetaData? metadata,
    dynamic replyToMessageId,
    bool? isForwarded,
    bool? isDeleted,
    dynamic deletedBy,
    bool? isEdited,
    dynamic editedAt,
    List<dynamic>? attachments,
    List<dynamic>? readBy,
    List<dynamic>? reactions,
    String? createdAt,
    String? updatedAt,
    int? iV,
  }) {
    return Messages(
      id: id ?? this.id,
      chatRoomId: chatRoomId ?? this.chatRoomId,
      senderType: senderType ?? this.senderType,
      senderId: senderId ?? this.senderId,
      senderEmail: senderEmail ?? this.senderEmail,
      message: message ?? this.message,
      messageType: messageType ?? this.messageType,
      metadata: metadata ?? this.metadata,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      isForwarded: isForwarded ?? this.isForwarded,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedBy: deletedBy ?? this.deletedBy,
      isEdited: isEdited ?? this.isEdited,
      editedAt: editedAt ?? this.editedAt,
      attachments: attachments ?? this.attachments,
      readBy: readBy ?? this.readBy,
      reactions: reactions ?? this.reactions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      iV: iV ?? this.iV,
    );
  }
}

extension MetaDataCopy on MetaData {
  MetaData copyWith({
    Invoice? invoice,
    String? ticketId,
    String? status,
    TicketDetails? ticketDetails,
    String? amount,
    bool? isPaid,
    String? action,
    String? messageId,
    String? updatedAt,
  }) {
    return MetaData(
      invoice: invoice ?? this.invoice,
      ticketId: ticketId ?? this.ticketId,
      status: status ?? this.status,
      ticketDetails: ticketDetails ?? this.ticketDetails,
      amount: amount ?? this.amount,
      isPaid: isPaid ?? this.isPaid,
      action: action ?? this.action,
      messageId: messageId ?? this.messageId,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

extension InvoiceCopy on Invoice {
  Invoice copyWith({
    String? id,
    String? ticketId,
    String? technicianId,
    String? clientUserId,
    int? labourHours,
    double? labourRate,
    String? partNames,
    double? partCost,
    double? travelFee,
    double? vat,
    String? invoiceNotes,
    String? status,
    bool? isApproved,
    String? approvedAt,
    bool? isDisputed,
    String? disputedAt,
    String? technicalNotes,
    String? disputedBy,
    String? disputeReason,
    String? sentAt,
    String? sentBy,
    String? sentTo,
    String? paymentIntentId,
    String? paymentStatus,
    String? paymentMethod,
    double? paymentAmount,
    String? paymentCurrency,
    String? paymentDate,
    String? paymentReceiptUrl,
    String? createdAt,
    String? updatedAt,
    int? v,
    double? totalCost,
    double? subTotal,
  }) {
    return Invoice(
      id: id ?? this.id,
      ticketId: ticketId ?? this.ticketId,
      technicianId: technicianId ?? this.technicianId,
      clientUserId: clientUserId ?? this.clientUserId,
      labourHours: labourHours ?? this.labourHours,
      labourRate: labourRate ?? this.labourRate,
      partNames: partNames ?? this.partNames,
      partCost: partCost ?? this.partCost,
      travelFee: travelFee ?? this.travelFee,
      vat: vat ?? this.vat,
      invoiceNotes: invoiceNotes ?? this.invoiceNotes,
      status: status ?? this.status,
      isApproved: isApproved ?? this.isApproved,
      approvedAt: approvedAt ?? this.approvedAt,
      isDisputed: isDisputed ?? this.isDisputed,
      disputedAt: disputedAt ?? this.disputedAt,
      technicalNotes: technicalNotes ?? this.technicalNotes,
      disputedBy: disputedBy ?? this.disputedBy,
      disputeReason: disputeReason ?? this.disputeReason,
      sentAt: sentAt ?? this.sentAt,
      sentBy: sentBy ?? this.sentBy,
      sentTo: sentTo ?? this.sentTo,
      paymentIntentId: paymentIntentId ?? this.paymentIntentId,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentAmount: paymentAmount ?? this.paymentAmount,
      paymentCurrency: paymentCurrency ?? this.paymentCurrency,
      paymentDate: paymentDate ?? this.paymentDate,
      paymentReceiptUrl: paymentReceiptUrl ?? this.paymentReceiptUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      v: v ?? this.v,
      totalCost: totalCost ?? this.totalCost,
      subTotal: subTotal ?? this.subTotal,
    );
  }
}

class MetaData {
  Invoice? invoice;
  String? ticketId;
  String? status;
  TicketDetails? ticketDetails;
  String? amount;
  bool? isPaid;
  String? action;
  String? messageId;
  String? updatedAt;

  MetaData({
    this.invoice,
    this.ticketId,
    this.status,
    this.ticketDetails,
    this.amount,
    this.isPaid,
    this.action,
    this.messageId,
    this.updatedAt,
  });

  MetaData.fromJson(Map<String, dynamic> json) {
    invoice = json['invoice'] != null ? Invoice.fromJson(json['invoice']) : null;
    ticketId = json['ticketId'];
    status = json['status'];
    ticketDetails = json['ticketDetails'] != null ? TicketDetails.fromJson(json['ticketDetails']) : null;
    amount = json['amount'];
    isPaid = json['isPaid'];
    action = json['action'];
    messageId = json['messageId'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (invoice != null) data['invoice'] = invoice!.toJson();
    data['ticketId'] = ticketId;
    data['status'] = status;
    if (ticketDetails != null) data['ticketDetails'] = ticketDetails!.toJson();
    data['amount'] = amount;
    data['isPaid'] = isPaid;
    data['action'] = action;
    data['messageId'] = messageId;
    data['updatedAt'] = updatedAt;
    return data;
  }
}


class Invoice {
  String? id;
  String? ticketId;
  String? technicianId;
  String? clientUserId;
  int? labourHours;
  double? labourRate;
  String? partNames;
  double? partCost;
  double? travelFee;
  double? vat;
  String? invoiceNotes;
  String? status;
  bool? isApproved;
  String? approvedAt;
  bool? isDisputed;
  String? disputedAt;
  String? technicalNotes;
  String? disputedBy;
  String? disputeReason;
  String? sentAt;
  String? sentBy;
  String? sentTo;
  String? paymentIntentId;
  String? paymentStatus;
  String? paymentMethod;
  double? paymentAmount;
  String? paymentCurrency;
  String? paymentDate;
  String? paymentReceiptUrl;
  String? createdAt;
  String? updatedAt;
  int? v;
  double? totalCost;
  double? subTotal;

  Invoice({
    this.id,
    this.ticketId,
    this.technicianId,
    this.clientUserId,
    this.labourHours,
    this.labourRate,
    this.partNames,
    this.partCost,
    this.travelFee,
    this.vat,
    this.invoiceNotes,
    this.status,
    this.isApproved,
    this.approvedAt,
    this.isDisputed,
    this.disputedAt,
    this.technicalNotes,
    this.disputedBy,
    this.disputeReason,
    this.sentAt,
    this.sentBy,
    this.sentTo,
    this.paymentIntentId,
    this.paymentStatus,
    this.paymentMethod,
    this.paymentAmount,
    this.paymentCurrency,
    this.paymentDate,
    this.paymentReceiptUrl,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.totalCost,
    this.subTotal,
  });

  Invoice.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    ticketId = json['ticketId'];
    technicianId = json['technicianId'];
    clientUserId = json['clientUserId'];
    labourHours = json['labourHours'];
    labourRate = (json['labourRate'] as num?)?.toDouble();
    partNames = json['partNames'];
    partCost = (json['partCost'] as num?)?.toDouble();
    travelFee = (json['travelFee'] as num?)?.toDouble();
    vat = (json['vat'] as num?)?.toDouble();
    invoiceNotes = json['invoiceNotes'];
    status = json['status'];
    isApproved = json['isApproved'];
    approvedAt = json['approvedAt'];
    isDisputed = json['isDisputed'];
    disputedAt = json['disputedAt'];
    technicalNotes = json['technicalNotes'];
    disputedBy = json['disputedBy'];
    disputeReason = json['disputeReason'];
    sentAt = json['sentAt'];
    sentBy = json['sentBy'];
    sentTo = json['sentTo'];
    paymentIntentId = json['paymentIntentId'];
    paymentStatus = json['paymentStatus'];
    paymentMethod = json['paymentMethod'];
    paymentAmount = (json['paymentAmount'] as num?)?.toDouble();
    paymentCurrency = json['paymentCurrency'];
    paymentDate = json['paymentDate'];
    paymentReceiptUrl = json['paymentReceiptUrl'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    v = json['__v'];
    totalCost = (json['totalCost'] as num?)?.toDouble();
    subTotal = (json['subTotal'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['_id'] = id;
    data['ticketId'] = ticketId;
    data['technicianId'] = technicianId;
    data['clientUserId'] = clientUserId;
    data['labourHours'] = labourHours;
    data['labourRate'] = labourRate;
    data['partNames'] = partNames;
    data['partCost'] = partCost;
    data['travelFee'] = travelFee;
    data['vat'] = vat;
    data['invoiceNotes'] = invoiceNotes;
    data['status'] = status;
    data['isApproved'] = isApproved;
    data['approvedAt'] = approvedAt;
    data['isDisputed'] = isDisputed;
    data['disputedAt'] = disputedAt;
    data['technicalNotes'] = technicalNotes;
    data['disputedBy'] = disputedBy;
    data['disputeReason'] = disputeReason;
    data['sentAt'] = sentAt;
    data['sentBy'] = sentBy;
    data['sentTo'] = sentTo;
    data['paymentIntentId'] = paymentIntentId;
    data['paymentStatus'] = paymentStatus;
    data['paymentMethod'] = paymentMethod;
    data['paymentAmount'] = paymentAmount;
    data['paymentCurrency'] = paymentCurrency;
    data['paymentDate'] = paymentDate;
    data['paymentReceiptUrl'] = paymentReceiptUrl;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = v;
    data['totalCost'] = totalCost;
    data['subTotal'] = subTotal;
    return data;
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
    final Map<String, dynamic> data = {};
    data['name'] = name;
    data['code'] = code;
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
    // if (this.data != null) {
    //   data['data'] = this.data!.toJson();
    // }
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
//     final Map<String, dynamic> data = {};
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
//       messages = [];
//       json['messages'].forEach((v) {
//         messages!.add(Messages.fromJson(v));
//       });
//     }
//     pagination =
//     json['pagination'] != null ? Pagination.fromJson(json['pagination']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = {};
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
//
//   // ✅ Normalize senderId whether it's String or Map
//   String? senderId;
//   String? senderEmail;
//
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
//         this.senderEmail,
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
//
//     // ✅ Handle senderId as String or Map
//     if (json['senderId'] is String) {
//       senderId = json['senderId'];
//     } else if (json['senderId'] is Map) {
//       senderId = json['senderId']['_id'];
//       senderEmail = json['senderId']['email'];
//     }
//
//     message = json['message'];
//     messageType = json['messageType'];
//     replyToMessageId = json['replyToMessageId'];
//     isForwarded = json['isForwarded'];
//     isDeleted = json['isDeleted'];
//     deletedBy = json['deletedBy'];
//     isEdited = json['isEdited'];
//     editedAt = json['editedAt'];
//     attachments = json['attachments'] ?? [];
//     readBy = json['readBy'] ?? [];
//     reactions = json['reactions'] ?? [];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = {};
//     data['_id'] = sId;
//     data['chatRoomId'] = chatRoomId;
//     data['senderType'] = senderType;
//     data['senderId'] = senderId;
//     if (senderEmail != null) data['senderEmail'] = senderEmail;
//     data['message'] = message;
//     data['messageType'] = messageType;
//     data['replyToMessageId'] = replyToMessageId;
//     data['isForwarded'] = isForwarded;
//     data['isDeleted'] = isDeleted;
//     data['deletedBy'] = deletedBy;
//     data['isEdited'] = isEdited;
//     data['editedAt'] = editedAt;
//     data['attachments'] = attachments ?? [];
//     data['readBy'] = readBy ?? [];
//     data['reactions'] = reactions ?? [];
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
//     final Map<String, dynamic> data = {};
//     data['total'] = total;
//     data['page'] = page;
//     data['limit'] = limit;
//     data['totalPages'] = totalPages;
//     return data;
//   }
// }
//
//
//
// extension ChatRoomModelCopy on ChatRoomModel {
//   ChatRoomModel copyWith({
//     bool? success,
//     int? statusCode,
//     String? codeMessage,
//     String? message,
//     Data? data,
//   }) {
//     return ChatRoomModel(
//       success: success ?? this.success,
//       statusCode: statusCode ?? this.statusCode,
//       codeMessage: codeMessage ?? this.codeMessage,
//       message: message ?? this.message,
//       data: data ?? this.data,
//     );
//   }
// }
//
// extension DataCopy on Data {
//   Data copyWith({
//     String? roomId,
//     List<Messages>? messages,
//     Pagination? pagination,
//   }) {
//     return Data(
//       roomId: roomId ?? this.roomId,
//       messages: messages ?? this.messages,
//       pagination: pagination ?? this.pagination,
//     );
//   }
// }
//
//
//
// class SendModel {
//   bool? success;
//   int? statusCode;
//   String? codeMessage;
//   String? message;
//   SendData? data;
//
//   SendModel(
//       {this.success,
//         this.statusCode,
//         this.codeMessage,
//         this.message,
//         this.data});
//
//   SendModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     statusCode = json['statusCode'];
//     codeMessage = json['codeMessage'];
//     message = json['message'];
//     data = json['data'] != null ? SendData.fromJson(json['data']) : null;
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
// class SendData {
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
//   String? sId;
//   String? createdAt;
//   String? updatedAt;
//   int? iV;
//
//   SendData(
//       {this.chatRoomId,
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
//         this.sId,
//         this.createdAt,
//         this.updatedAt,
//         this.iV});
//
//   SendData.fromJson(Map<String, dynamic> json) {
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
//     sId = json['_id'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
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
//     data['_id'] = sId;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = iV;
//     return data;
//   }
// }
