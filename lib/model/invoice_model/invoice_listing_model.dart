class InvoiceListingModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  InvoiceData? data;

  InvoiceListingModel(
      {this.success, this.statusCode, this.codeMessage, this.message, this.data});

  InvoiceListingModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? InvoiceData.fromJson(json['data']) : null;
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

class InvoiceData {
  List<Invoices>? invoices;
  Pagination? pagination;
  Summary? summary;

  InvoiceData({this.invoices, this.pagination, this.summary});

  InvoiceData.fromJson(Map<String, dynamic> json) {
    if (json['invoices'] != null) {
      invoices = <Invoices>[];
      json['invoices'].forEach((v) {
        invoices!.add(Invoices.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
    summary = json['summary'] != null ? Summary.fromJson(json['summary']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (invoices != null) {
      data['invoices'] = invoices!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    if (summary != null) {
      data['summary'] = summary!.toJson();
    }
    return data;
  }
}

class Invoices {
  String? invoiceId;
  String? ticketId;
  String? status;
  String? vesselName;
  String? sentDate;
  String? finalAmount;
  String? viewedAt;
  String? currentStatus;
  String? disputeReason;
  String? paymentMethod;
  String? technicianNotes;

  Invoices({
    this.invoiceId,
    this.ticketId,
    this.status,
    this.vesselName,
    this.sentDate,
    this.finalAmount,
    this.viewedAt,
    this.currentStatus,
    this.disputeReason,
    this.paymentMethod,
    this.technicianNotes,
  });

  Invoices.fromJson(Map<String, dynamic> json) {
    invoiceId = json['invoiceId'];
    ticketId = json['ticketId'];
    status = json['status'];
    vesselName = json['vessel_name'];
    sentDate = json['sentDate'];
    finalAmount = json['finalAmount'];
    viewedAt = json['viewedAt'];
    currentStatus = json['currentStatus'];
    disputeReason = json['disputeReason'];
    paymentMethod = json['paymentMethod'];
    technicianNotes = json['technicianNotes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['invoiceId'] = invoiceId;
    data['ticketId'] = ticketId;
    data['status'] = status;
    data['vessel_name'] = vesselName;
    data['sentDate'] = sentDate;
    data['finalAmount'] = finalAmount;
    data['viewedAt'] = viewedAt;
    data['currentStatus'] = currentStatus;
    data['disputeReason'] = disputeReason;
    data['paymentMethod'] = paymentMethod;
    data['technicianNotes'] = technicianNotes;
    return data;
  }
}

class Pagination {
  int? currentPage;
  int? totalPages;
  int? totalInvoices;
  bool? hasNextPage;
  bool? hasPrevPage;

  Pagination(
      {this.currentPage,
        this.totalPages,
        this.totalInvoices,
        this.hasNextPage,
        this.hasPrevPage});

  Pagination.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
    totalInvoices = json['totalInvoices'];
    hasNextPage = json['hasNextPage'];
    hasPrevPage = json['hasPrevPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    data['totalInvoices'] = totalInvoices;
    data['hasNextPage'] = hasNextPage;
    data['hasPrevPage'] = hasPrevPage;
    return data;
  }
}

class Summary {
  dynamic nId;
  int? totalInvoices;
  int? totalAmount;
  int? totalPartsCost;
  int? totalTravelFees;
  int? pendingInvoices;
  int? approvedInvoices;
  int? rejectedInvoices;

  Summary(
      {this.nId,
        this.totalInvoices,
        this.totalAmount,
        this.totalPartsCost,
        this.totalTravelFees,
        this.pendingInvoices,
        this.approvedInvoices,
        this.rejectedInvoices});

  Summary.fromJson(Map<String, dynamic> json) {
    nId = json['_id'];
    totalInvoices = json['totalInvoices'];
    totalAmount = json['totalAmount'];
    totalPartsCost = json['totalPartsCost'];
    totalTravelFees = json['totalTravelFees'];
    pendingInvoices = json['pendingInvoices'];
    approvedInvoices = json['approvedInvoices'];
    rejectedInvoices = json['rejectedInvoices'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = nId;
    data['totalInvoices'] = totalInvoices;
    data['totalAmount'] = totalAmount;
    data['totalPartsCost'] = totalPartsCost;
    data['totalTravelFees'] = totalTravelFees;
    data['pendingInvoices'] = pendingInvoices;
    data['approvedInvoices'] = approvedInvoices;
    data['rejectedInvoices'] = rejectedInvoices;
    return data;
  }
}