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
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['statusCode'] = this.statusCode;
    data['codeMessage'] = this.codeMessage;
    data['message'] = this.message;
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
        assignedTicketList!.add(new AssignedTicketList.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.assignedTicketList != null) {
      data['assignedTicketList'] =
          this.assignedTicketList!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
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
        ? new TicketCodeDetails.fromJson(json['ticketCodeDetails'])
        : null;
    vesselName = json['vesselName'];
    issueCategoryName = json['issueCategoryName'];
    clientName = json['clientName'];
    formattedLatLng = json['formattedLatLng'] != null
        ? new FormattedLatLng.fromJson(json['formattedLatLng'])
        : null;
    unformatLatLngData = json['unformatLatLngData'] != null
        ? new UnformatLatLngData.fromJson(json['unformatLatLngData'])
        : null;
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ticketId'] = this.ticketId;
    data['formatTicketInfo'] = this.formatTicketInfo;
    data['urgencyLevel'] = this.urgencyLevel;
    data['status'] = this.status;
    if (this.ticketCodeDetails != null) {
      data['ticketCodeDetails'] = this.ticketCodeDetails!.toJson();
    }
    data['vesselName'] = this.vesselName;
    data['issueCategoryName'] = this.issueCategoryName;
    data['clientName'] = this.clientName;
    if (this.formattedLatLng != null) {
      data['formattedLatLng'] = this.formattedLatLng!.toJson();
    }
    if (this.unformatLatLngData != null) {
      data['unformatLatLngData'] = this.unformatLatLngData!.toJson();
    }
    data['createdAt'] = this.createdAt;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['code'] = this.code;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['latDms'] = this.latDms;
    data['longDms'] = this.longDms;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['addressLine1'] = this.addressLine1;
    data['city'] = this.city;
    data['state'] = this.state;
    data['zipcode'] = this.zipcode;
    data['country'] = this.country;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalTickets'] = this.totalTickets;
    data['currentPage'] = this.currentPage;
    data['limit'] = this.limit;
    data['totalPages'] = this.totalPages;
    data['hasNextPage'] = this.hasNextPage;
    data['hasPrevPage'] = this.hasPrevPage;
    return data;
  }
}
