class TicketDetailModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  TicketDetailModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  TicketDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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

class Data {
  String? ticketId;
  String? ticketStatus;
  dynamic clientRoomId;
  String? ticketAssignedTime;
  TicketCodeDetails? ticketCodeDetails;
  ClientInfo? clientInfo;
  VesselInfo? vesselInfo;
  ReportDetails? reportDetails;

  Data({
    this.ticketId,
    this.ticketStatus,
    this.clientRoomId,
    this.ticketAssignedTime,
    this.ticketCodeDetails,
    this.clientInfo,
    this.vesselInfo,
    this.reportDetails,
  });

  Data.fromJson(Map<String, dynamic> json) {
    ticketId = json['ticketId'];
    ticketStatus = json['ticketStatus'];
    clientRoomId = json['clientRoomId'];
    ticketAssignedTime = json['ticketAssignedTime'];
    ticketCodeDetails = json['ticketCodeDetails'] != null
        ? TicketCodeDetails.fromJson(json['ticketCodeDetails'])
        : null;
    clientInfo = json['clientInfo'] != null
        ? ClientInfo.fromJson(json['clientInfo'])
        : null;
    vesselInfo = json['vesselInfo'] != null
        ? VesselInfo.fromJson(json['vesselInfo'])
        : null;
    reportDetails = json['reportDetails'] != null
        ? ReportDetails.fromJson(json['reportDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['ticketId'] = ticketId;
    data['ticketStatus'] = ticketStatus;
    data['clientRoomId'] = clientRoomId;
    data['ticketAssignedTime'] = ticketAssignedTime;
    if (ticketCodeDetails != null) {
      data['ticketCodeDetails'] = ticketCodeDetails!.toJson();
    }
    if (clientInfo != null) {
      data['clientInfo'] = clientInfo!.toJson();
    }
    if (vesselInfo != null) {
      data['vesselInfo'] = vesselInfo!.toJson();
    }
    if (reportDetails != null) {
      data['reportDetails'] = reportDetails!.toJson();
    }
    return data;
  }
}

class TicketCodeDetails {
  String? name;
  String? code;

  TicketCodeDetails({this.name, this.code});

  TicketCodeDetails.fromJson(Map<String, dynamic> json) {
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

class ClientInfo {
  String? fullName;
  String? email;
  String? countryCode;
  String? phoneNumber;
  String? clientId;

  ClientInfo(
      {this.fullName, this.email, this.countryCode, this.phoneNumber, this.clientId});

  ClientInfo.fromJson(Map<String, dynamic> json) {
    fullName = json['fullName'];
    email = json['email'];
    countryCode = json['countryCode'];
    phoneNumber = json['phoneNumber'];
    clientId = json['clientId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['fullName'] = fullName;
    data['email'] = email;
    data['countryCode'] = countryCode;
    data['phoneNumber'] = phoneNumber;
    data['clientId'] = clientId;
    return data;
  }
}

// class Data {
//   String? ticketId;
//   String? ticketStatus;
//   ClientInfo? clientInfo;
//   VesselInfo? vesselInfo;
//   ReportDetails? reportDetails;
//
//   Data(
//       {this.ticketId,
//         this.ticketStatus,
//         this.clientInfo,
//         this.vesselInfo,
//         this.reportDetails});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     ticketId = json['ticketId'];
//     ticketStatus = json['ticketStatus'];
//     clientInfo = json['clientInfo'] != null
//         ? new ClientInfo.fromJson(json['clientInfo'])
//         : null;
//     vesselInfo = json['vesselInfo'] != null
//         ? new VesselInfo.fromJson(json['vesselInfo'])
//         : null;
//     reportDetails = json['reportDetails'] != null
//         ? new ReportDetails.fromJson(json['reportDetails'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['ticketId'] = this.ticketId;
//     data['ticketStatus'] = this.ticketStatus;
//     if (this.clientInfo != null) {
//       data['clientInfo'] = this.clientInfo!.toJson();
//     }
//     if (this.vesselInfo != null) {
//       data['vesselInfo'] = this.vesselInfo!.toJson();
//     }
//     if (this.reportDetails != null) {
//       data['reportDetails'] = this.reportDetails!.toJson();
//     }
//     return data;
//   }
// }
//
// class ClientInfo {
//   String? fullName;
//   String? email;
//   String? phone;
//   String? clientId;
//
//   ClientInfo({this.fullName, this.email, this.phone, this.clientId});
//
//   ClientInfo.fromJson(Map<String, dynamic> json) {
//     fullName = json['fullName'];
//     email = json['email'];
//     phone = json['phone'];
//     clientId = json['clientId'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['fullName'] = this.fullName;
//     data['email'] = this.email;
//     data['phone'] = this.phone;
//     data['clientId'] = this.clientId;
//     return data;
//   }
// }

class VesselInfo {
  String? name;
  String? yatchMake;
  String? boatType;
  UnformatLatLngData? unformatLatLngData;
  FormattedLatLng? formattedLatLng;

  VesselInfo(
      {this.name,
        this.yatchMake,
        this.boatType,
        this.unformatLatLngData,
        this.formattedLatLng});

  VesselInfo.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    yatchMake = json['yatchMake'];
    boatType = json['boatType'];
    unformatLatLngData = json['unformatLatLngData'] != null
        ? UnformatLatLngData.fromJson(json['unformatLatLngData'])
        : null;
    formattedLatLng = json['formattedLatLng'] != null
        ? FormattedLatLng.fromJson(json['formattedLatLng'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['yatchMake'] = yatchMake;
    data['boatType'] = boatType;
    if (unformatLatLngData != null) {
      data['unformatLatLngData'] = unformatLatLngData!.toJson();
    }
    if (formattedLatLng != null) {
      data['formattedLatLng'] = formattedLatLng!.toJson();
    }
    return data;
  }
}

class UnformatLatLngData {
  dynamic latitude;
  dynamic longitude;
  String? addressLine1;
  String? city;
  String? state;
  String? zipcode;
  String? country;

  UnformatLatLngData(
      {this.latitude,
        this.longitude,
        this.addressLine1,
        this.city,
        this.state,
        this.zipcode,
        this.country});

  UnformatLatLngData.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
    addressLine1 = json['addressLine1'];
    city = json['city'];
    state = json['state'];
    zipcode = json['zipcode'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['addressLine1'] = addressLine1;
    data['city'] = city;
    data['state'] = state;
    data['zipcode'] = zipcode;
    data['country'] = country;
    return data;
  }
}

class FormattedLatLng {
  String? latDms;
  String? longDms;

  FormattedLatLng({this.latDms, this.longDms});

  FormattedLatLng.fromJson(Map<String, dynamic> json) {
    latDms = json['latDms'];
    longDms = json['longDms'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latDms'] = latDms;
    data['longDms'] = longDms;
    return data;
  }
}

class ReportDetails {
  String? createdAt;
  String? urgencyLevel;
  String? description;
  String? issueCategory;
  bool? isAccepted;
  bool? isDeclined;
  List<Attachments>? attachments;

  ReportDetails(
      {this.createdAt,
        this.urgencyLevel,
        this.description,
        this.issueCategory,
        this.isAccepted,
        this.isDeclined,
        this.attachments});

  ReportDetails.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    urgencyLevel = json['urgencyLevel'];
    description = json['description'];
    issueCategory = json['issueCategory'];
    isAccepted = json['isAccepted'];
    isDeclined = json['isDeclined'];
    if (json['attachments'] != null) {
      attachments = <Attachments>[];
      json['attachments'].forEach((v) {
        attachments!.add(Attachments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['createdAt'] = createdAt;
    data['urgencyLevel'] = urgencyLevel;
    data['description'] = description;
    data['issueCategory'] = issueCategory;
    data['isAccepted'] = isAccepted;
    data['isDeclined'] = isDeclined;
    if (attachments != null) {
      data['attachments'] = attachments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Attachments {
  String? url;
  String? originalName;
  String? filename;
  String? uploadedPath;
  String? fileType;
  int? fileSize;
  String? uploadedAt;
  String? sId;

  Attachments(
      {this.originalName,
        this.url,
        this.filename,
        this.uploadedPath,
        this.fileType,
        this.fileSize,
        this.uploadedAt,
        this.sId});

  Attachments.fromJson(Map<String, dynamic> json) {
    originalName = json['originalName'];
    url = json['url'];
    filename = json['filename'];
    uploadedPath = json['uploadedPath'];
    fileType = json['fileType'];
    fileSize = json['fileSize'];
    uploadedAt = json['uploadedAt'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['originalName'] = originalName;
    data['url'] = url;
    data['filename'] = filename;
    data['uploadedPath'] = uploadedPath;
    data['fileType'] = fileType;
    data['fileSize'] = fileSize;
    data['uploadedAt'] = uploadedAt;
    data['_id'] = sId;
    return data;
  }
}
