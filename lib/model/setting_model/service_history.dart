class ServiceHistoryModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  ServiceHistoryModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  ServiceHistoryModel.fromJson(Map<String, dynamic> json) {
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
  List<Tickets>? tickets;
  Pagination? pagination;
  Filters? filters;

  Data({this.tickets, this.pagination, this.filters});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['tickets'] != null) {
      tickets = <Tickets>[];
      json['tickets'].forEach((v) {
        tickets!.add(Tickets.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
    filters =
    json['filters'] != null ? Filters.fromJson(json['filters']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (tickets != null) {
      data['tickets'] = tickets!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    if (filters != null) {
      data['filters'] = filters!.toJson();
    }
    return data;
  }
}

class Tickets {
  String? id;
  String? ticketCode;
  String? vesselName;
  String? vesselType;
  String? issueCategory;
  String? issueDescription;
  String? clientName;
  String? clientEmail;
  String? clientPhone;
  String? urgencyLevel;
  String? status;
  Location? location;
  PriceDetails? priceDetails;
  InvoiceInfo? invoiceInfo;
  TechnicianTimeline? technicianTimeline;
  String? createdAt;
  String? updatedAt;

  Tickets(
      {this.id,
        this.ticketCode,
        this.vesselName,
        this.vesselType,
        this.issueCategory,
        this.issueDescription,
        this.clientName,
        this.clientEmail,
        this.clientPhone,
        this.urgencyLevel,
        this.status,
        this.location,
        this.priceDetails,
        this.invoiceInfo,
        this.technicianTimeline,
        this.createdAt,
        this.updatedAt});

  Tickets.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    ticketCode = json['ticketCode'];
    vesselName = json['vesselName'];
    vesselType = json['vesselType'];
    issueCategory = json['issueCategory'];
    issueDescription = json['issueDescription'];
    clientName = json['clientName'];
    clientEmail = json['clientEmail'];
    clientPhone = json['clientPhone'];
    urgencyLevel = json['urgencyLevel'];
    status = json['status'];
    location = json['location'] != null
        ? Location.fromJson(json['location'])
        : null;
    priceDetails = json['priceDetails'] != null
        ? PriceDetails.fromJson(json['priceDetails'])
        : null;
    invoiceInfo = json['invoiceInfo'] != null
        ? InvoiceInfo.fromJson(json['invoiceInfo'])
        : null;
    technicianTimeline = json['technicianTimeline'] != null
        ? TechnicianTimeline.fromJson(json['technicianTimeline'])
        : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['ticketCode'] = ticketCode;
    data['vesselName'] = vesselName;
    data['vesselType'] = vesselType;
    data['issueCategory'] = issueCategory;
    data['issueDescription'] = issueDescription;
    data['clientName'] = clientName;
    data['clientEmail'] = clientEmail;
    data['clientPhone'] = clientPhone;
    data['urgencyLevel'] = urgencyLevel;
    data['status'] = status;
    if (location != null) {
      data['location'] = location!.toJson();
    }
    if (priceDetails != null) {
      data['priceDetails'] = priceDetails!.toJson();
    }
    if (invoiceInfo != null) {
      data['invoiceInfo'] = invoiceInfo!.toJson();
    }
    if (technicianTimeline != null) {
      data['technicianTimeline'] = technicianTimeline!.toJson();
    }
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class Location {
  String? address;
  String? city;
  String? state;
  String? country;

  Location({this.address, this.city, this.state, this.country});

  Location.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['address'] = address;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    return data;
  }
}

class PriceDetails {
  String? currency;
  int? baseAmount;
  int? travelFee;
  int? partsFee;
  int? gst;

  PriceDetails(
      {this.currency,
        this.baseAmount,
        this.travelFee,
        this.partsFee,
        this.gst});

  PriceDetails.fromJson(Map<String, dynamic> json) {
    currency = json['currency'];
    baseAmount = json['baseAmount'];
    travelFee = json['travelFee'];
    partsFee = json['partsFee'];
    gst = json['gst'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currency'] = currency;
    data['baseAmount'] = baseAmount;
    data['travelFee'] = travelFee;
    data['partsFee'] = partsFee;
    data['gst'] = gst;
    return data;
  }
}

class InvoiceInfo {
  String? id;
  String? status;
  int? labourHours;
  int? labourRate;

  InvoiceInfo({this.id, this.status, this.labourHours, this.labourRate});

  InvoiceInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    labourHours = json['labourHours'];
    labourRate = json['labourRate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['status'] = status;
    data['labourHours'] = labourHours;
    data['labourRate'] = labourRate;
    return data;
  }
}

class TechnicianTimeline {
  String? assignedAt;

  TechnicianTimeline({this.assignedAt});

  TechnicianTimeline.fromJson(Map<String, dynamic> json) {
    assignedAt = json['assignedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['assignedAt'] = assignedAt;
    return data;
  }
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalCount;
  bool? hasNextPage;
  bool? hasPrevPage;
  int? limit;

  Pagination(
      {this.currentPage,
        this.totalPages,
        this.totalCount,
        this.hasNextPage,
        this.hasPrevPage,
        this.limit});

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalCount = json['totalCount'];
    hasNextPage = json['hasNextPage'];
    hasPrevPage = json['hasPrevPage'];
    limit = json['limit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    data['totalCount'] = totalCount;
    data['hasNextPage'] = hasNextPage;
    data['hasPrevPage'] = hasPrevPage;
    data['limit'] = limit;
    return data;
  }
}

class Filters {
  String? status;
  String? search;
  String? sortBy;
  String? sortOrder;

  Filters({this.status, this.search, this.sortBy, this.sortOrder});

  Filters.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    search = json['search'];
    sortBy = json['sortBy'];
    sortOrder = json['sortOrder'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['search'] = search;
    data['sortBy'] = sortBy;
    data['sortOrder'] = sortOrder;
    return data;
  }
}
