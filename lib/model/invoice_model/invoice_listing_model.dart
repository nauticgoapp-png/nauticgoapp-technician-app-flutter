class InvoiceListingModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  InvoiceData? data;

  InvoiceListingModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  InvoiceListingModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
    data = json['data'] != null ? new InvoiceData.fromJson(json['data']) : null;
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

class InvoiceData {
  List<Invoices>? invoices;
  Pagination? pagination;
  Summary? summary;

  InvoiceData({this.invoices, this.pagination, this.summary});

  InvoiceData.fromJson(Map<String, dynamic> json) {
    if (json['invoices'] != null) {
      invoices = <Invoices>[];
      json['invoices'].forEach((v) {
        invoices!.add(new Invoices.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
    summary =
    json['summary'] != null ? new Summary.fromJson(json['summary']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.invoices != null) {
      data['invoices'] = this.invoices!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    if (this.summary != null) {
      data['summary'] = this.summary!.toJson();
    }
    return data;
  }
}

class Invoices {
  String? invoiceId;
  String? ticketId;
  String? status;
  String? finalAmount;

  Invoices({this.invoiceId, this.ticketId, this.status, this.finalAmount});

  Invoices.fromJson(Map<String, dynamic> json) {
    invoiceId = json['invoiceId'];
    ticketId = json['ticketId'];
    status = json['status'];
    finalAmount = json['finalAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['invoiceId'] = this.invoiceId;
    data['ticketId'] = this.ticketId;
    data['status'] = this.status;
    data['finalAmount'] = this.finalAmount;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['currentPage'] = this.currentPage;
    data['totalPages'] = this.totalPages;
    data['totalInvoices'] = this.totalInvoices;
    data['hasNextPage'] = this.hasNextPage;
    data['hasPrevPage'] = this.hasPrevPage;
    return data;
  }
}

class Summary {
  Null? nId;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.nId;
    data['totalInvoices'] = this.totalInvoices;
    data['totalAmount'] = this.totalAmount;
    data['totalPartsCost'] = this.totalPartsCost;
    data['totalTravelFees'] = this.totalTravelFees;
    data['pendingInvoices'] = this.pendingInvoices;
    data['approvedInvoices'] = this.approvedInvoices;
    data['rejectedInvoices'] = this.rejectedInvoices;
    return data;
  }
}
