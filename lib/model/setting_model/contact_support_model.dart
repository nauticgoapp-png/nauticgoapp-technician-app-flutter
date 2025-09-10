class ContactSupportResponse {
  final bool? success;
  final int? statusCode;
  final String? codeMessage;
  final String? message;
  final ContactSupportData? data;

  ContactSupportResponse({
    this.success,
    this.statusCode,
    this.codeMessage,
    this.message,
    this.data,
  });

  factory ContactSupportResponse.fromJson(Map<String, dynamic> json) {
    return ContactSupportResponse(
      success: json['success'],
      statusCode: json['statusCode'],
      codeMessage: json['codeMessage'],
      message: json['message'],
      data: json['data'] != null
          ? ContactSupportData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'statusCode': statusCode,
      'codeMessage': codeMessage,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class ContactSupportData {
  final List<ContactSupport>? contactSupports;
  final Pagination? pagination;
  final Map<String, dynamic>? filters;

  ContactSupportData({this.contactSupports, this.pagination, this.filters});

  factory ContactSupportData.fromJson(Map<String, dynamic> json) {
    return ContactSupportData(
      contactSupports: (json['contactSupports'] as List<dynamic>?)
          ?.map((e) => ContactSupport.fromJson(e))
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'])
          : null,
      filters: json['filters'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contactSupports':
      contactSupports?.map((contact) => contact.toJson()).toList(),
      'pagination': pagination?.toJson(),
      'filters': filters,
    };
  }
}

class ContactSupport {
  final String? id;
  final String? requestNumber;
  final String? subject;
  final String? message;
  final String? category;
  final String? priority;
  final String? status;
  final String? requesterLoginId;
  final String? requesterAddress;
  final String? requesterCity;
  final String? requesterState;
  final String? requesterCountry;
  final List<Attachment>? attachments;
  final List<String>? tags;
  final String? adminResponse;
  final String? createdAt;
  final String? updatedAt;
  final String? resolvedAt;
  final String? closedAt;
  final String? formattedCreatedAt;
  final String? timeSinceCreation;

  ContactSupport({
    this.id,
    this.requestNumber,
    this.subject,
    this.message,
    this.category,
    this.priority,
    this.status,
    this.requesterLoginId,
    this.requesterAddress,
    this.requesterCity,
    this.requesterState,
    this.requesterCountry,
    this.attachments,
    this.adminResponse,
    this.tags,
    this.createdAt,
    this.updatedAt,
    this.resolvedAt,
    this.closedAt,
    this.formattedCreatedAt,
    this.timeSinceCreation,
  });

  factory ContactSupport.fromJson(Map<String, dynamic> json) {
    return ContactSupport(
      id: json['_id'],
      requestNumber: json['requestNumber'],
      subject: json['subject'],
      message: json['message'],
      category: json['category'],
      priority: json['priority'],
      status: json['status'],
      requesterLoginId: json['requesterLoginId'],
      requesterAddress: json['requesterAddress'],
      requesterCity: json['requesterCity'],
      requesterState: json['requesterState'],
      requesterCountry: json['requesterCountry'],
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => Attachment.fromJson(e))
          .toList(),
      tags: (json['tags'] as List<dynamic>?)?.cast<String>(),
      adminResponse: json['adminResponse'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      resolvedAt: json['resolvedAt'],
      closedAt: json['closedAt'],
      formattedCreatedAt: json['formattedCreatedAt'],
      timeSinceCreation: json['timeSinceCreation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'requestNumber': requestNumber,
      'subject': subject,
      'message': message,
      'category': category,
      'priority': priority,
      'status': status,
      'requesterLoginId': requesterLoginId,
      'requesterAddress': requesterAddress,
      'requesterCity': requesterCity,
      'requesterState': requesterState,
      'requesterCountry': requesterCountry,
      'attachments': attachments?.map((a) => a.toJson()).toList(),
      'tags': tags,
      'adminResponse': adminResponse,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'resolvedAt': resolvedAt,
      'closedAt': closedAt,
      'formattedCreatedAt': formattedCreatedAt,
      'timeSinceCreation': timeSinceCreation,
    };
  }
}

class Attachment {
  final String? filename;
  final String? originalName;
  final String? mimetype;
  final int? size;
  final String? uploadedPath;
  final String? uploadedAt;
  final String? id;

  Attachment({
    this.filename,
    this.originalName,
    this.mimetype,
    this.size,
    this.uploadedPath,
    this.uploadedAt,
    this.id,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) {
    return Attachment(
      filename: json['filename'],
      originalName: json['originalName'],
      mimetype: json['mimetype'],
      size: json['size'],
      uploadedPath: json['uploadedPath'],
      uploadedAt: json['uploadedAt'],
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'filename': filename,
      'originalName': originalName,
      'mimetype': mimetype,
      'size': size,
      'uploadedPath': uploadedPath,
      'uploadedAt': uploadedAt,
      '_id': id,
    };
  }
}

class Pagination {
  final int? currentPage;
  final int? totalPages;
  final int? totalCount;
  final bool? hasNextPage;
  final bool? hasPrevPage;
  final int? limit;

  Pagination({
    this.currentPage,
    this.totalPages,
    this.totalCount,
    this.hasNextPage,
    this.hasPrevPage,
    this.limit,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: json['currentPage'],
      totalPages: json['totalPages'],
      totalCount: json['totalCount'],
      hasNextPage: json['hasNextPage'],
      hasPrevPage: json['hasPrevPage'],
      limit: json['limit'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentPage': currentPage,
      'totalPages': totalPages,
      'totalCount': totalCount,
      'hasNextPage': hasNextPage,
      'hasPrevPage': hasPrevPage,
      'limit': limit,
    };
  }
}
