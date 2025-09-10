class TechnicianJobModel {
  bool? success;
  dynamic statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  TechnicianJobModel(
      {this.success,
      this.statusCode,
      this.codeMessage,
      this.message,
      this.data});

  TechnicianJobModel.fromJson(Map<String, dynamic> json) {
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
  List<AssignedTicketList>? assignedTicketList;
  Pagination? pagination;

  Data({this.assignedTicketList, this.pagination});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['assignedTicketList'] != null) {
      assignedTicketList = <AssignedTicketList>[];
      json['assignedTicketList'].forEach((v) {
        assignedTicketList!.add(AssignedTicketList.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (assignedTicketList != null) {
      data['assignedTicketList'] =
          assignedTicketList!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    return data;
  }
}

class AssignedTicketList {
  String? ticketId;
  String? formatTicketInfo;
  String? urgencyLevel;
  String? status;
  TicketCodeDetails? ticketCodeDetails;
  String? vesselName;
  String? issueCategoryName;
  String? clientName;
  FormattedLatLng? formattedLatLng;
  UnformatLatLngData? unformatLatLngData;
  String? createdAt;

  AssignedTicketList(
      {this.ticketId,
      this.formatTicketInfo,
      this.urgencyLevel,
      this.status,
      this.ticketCodeDetails,
      this.vesselName,
      this.issueCategoryName,
      this.clientName,
      this.formattedLatLng,
      this.unformatLatLngData,
      this.createdAt});

  AssignedTicketList.fromJson(Map<String, dynamic> json) {
    ticketId = json['ticketId'];
    formatTicketInfo = json['formatTicketInfo'];
    urgencyLevel = json['urgencyLevel'];
    status = json['status'];
    ticketCodeDetails = json['ticketCodeDetails'] != null
        ? TicketCodeDetails.fromJson(json['ticketCodeDetails'])
        : null;
    vesselName = json['vesselName'];
    issueCategoryName = json['issueCategoryName'];
    clientName = json['clientName'];
    formattedLatLng = json['formattedLatLng'] != null
        ? FormattedLatLng.fromJson(json['formattedLatLng'])
        : null;
    unformatLatLngData = json['unformatLatLngData'] != null
        ? UnformatLatLngData.fromJson(json['unformatLatLngData'])
        : null;
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ticketId'] = ticketId;
    data['formatTicketInfo'] = formatTicketInfo;
    data['urgencyLevel'] = urgencyLevel;
    data['status'] = status;
    if (ticketCodeDetails != null) {
      data['ticketCodeDetails'] = ticketCodeDetails!.toJson();
    }
    data['vesselName'] = vesselName;
    data['issueCategoryName'] = issueCategoryName;
    data['clientName'] = clientName;
    if (formattedLatLng != null) {
      data['formattedLatLng'] = formattedLatLng!.toJson();
    }
    if (unformatLatLngData != null) {
      data['unformatLatLngData'] = unformatLatLngData!.toJson();
    }
    data['createdAt'] = createdAt;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['code'] = code;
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

class Pagination {
  dynamic totalTickets;
  dynamic currentPage;
  dynamic limit;
  dynamic totalPages;
  bool? hasNextPage;
  bool? hasPrevPage;

  Pagination(
      {this.totalTickets,
      this.currentPage,
      this.limit,
      this.totalPages,
      this.hasNextPage,
      this.hasPrevPage});

  Pagination.fromJson(Map<String, dynamic> json) {
    totalTickets = json['totalTickets'];
    currentPage = json['currentPage'];
    limit = json['limit'];
    totalPages = json['totalPages'];
    hasNextPage = json['hasNextPage'];
    hasPrevPage = json['hasPrevPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalTickets'] = totalTickets;
    data['currentPage'] = currentPage;
    data['limit'] = limit;
    data['totalPages'] = totalPages;
    data['hasNextPage'] = hasNextPage;
    data['hasPrevPage'] = hasPrevPage;
    return data;
  }
}
