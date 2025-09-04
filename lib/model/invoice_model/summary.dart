class InvoiceSummaryModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  InvoiceSummaryModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  InvoiceSummaryModel.fromJson(Map<String, dynamic> json) {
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
  Invoice? invoice;
  ClientInfo? clientInfo;
  VesselInfo? vesselInfo;
  TicketInfo? ticketInfo;
  InvoiceDetails? invoiceDetails;
  TechnicianInfo? technicianInfo;
  PaymentStatus? paymentStatus;

  Data(
      {this.invoice,
        this.clientInfo,
        this.vesselInfo,
        this.ticketInfo,
        this.invoiceDetails,
        this.technicianInfo,
        this.paymentStatus});

  Data.fromJson(Map<String, dynamic> json) {
    invoice =
    json['invoice'] != null ? new Invoice.fromJson(json['invoice']) : null;
    clientInfo = json['clientInfo'] != null
        ? new ClientInfo.fromJson(json['clientInfo'])
        : null;
    vesselInfo = json['vesselInfo'] != null
        ? new VesselInfo.fromJson(json['vesselInfo'])
        : null;
    ticketInfo = json['ticketInfo'] != null
        ? new TicketInfo.fromJson(json['ticketInfo'])
        : null;
    invoiceDetails = json['invoiceDetails'] != null
        ? new InvoiceDetails.fromJson(json['invoiceDetails'])
        : null;
    technicianInfo = json['technicianInfo'] != null
        ? new TechnicianInfo.fromJson(json['technicianInfo'])
        : null;
    paymentStatus = json['paymentStatus'] != null
        ? new PaymentStatus.fromJson(json['paymentStatus'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.invoice != null) {
      data['invoice'] = this.invoice!.toJson();
    }
    if (this.clientInfo != null) {
      data['clientInfo'] = this.clientInfo!.toJson();
    }
    if (this.vesselInfo != null) {
      data['vesselInfo'] = this.vesselInfo!.toJson();
    }
    if (this.ticketInfo != null) {
      data['ticketInfo'] = this.ticketInfo!.toJson();
    }
    if (this.invoiceDetails != null) {
      data['invoiceDetails'] = this.invoiceDetails!.toJson();
    }
    if (this.technicianInfo != null) {
      data['technicianInfo'] = this.technicianInfo!.toJson();
    }
    if (this.paymentStatus != null) {
      data['paymentStatus'] = this.paymentStatus!.toJson();
    }
    return data;
  }
}

class Invoice {
  String? sId;
  String? invoiceNumber;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? invoiceNotes;

  Invoice(
      {this.sId,
        this.invoiceNumber,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.invoiceNotes});

  Invoice.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    invoiceNumber = json['invoiceNumber'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    invoiceNotes = json['invoiceNotes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['invoiceNumber'] = this.invoiceNumber;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['invoiceNotes'] = this.invoiceNotes;
    return data;
  }
}

class ClientInfo {
  String? userId;
  String? fullname;
  String? email;
  String? phoneNumber;
  Address? address;

  ClientInfo(
      {this.userId, this.fullname, this.email, this.phoneNumber, this.address});

  ClientInfo.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    fullname = json['fullname'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['fullname'] = this.fullname;
    data['email'] = this.email;
    data['phoneNumber'] = this.phoneNumber;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    return data;
  }
}

class Address {
  String? city;
  String? state;
  String? country;
  String? postalCode;

  Address({this.city, this.state, this.country, this.postalCode});

  Address.fromJson(Map<String, dynamic> json) {
    city = json['city'];
    state = json['state'];
    country = json['country'];
    postalCode = json['postalCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['city'] = this.city;
    data['state'] = this.state;
    data['country'] = this.country;
    data['postalCode'] = this.postalCode;
    return data;
  }
}

class VesselInfo {
  String? vesselId;
  String? vesselName;

  VesselInfo({this.vesselId, this.vesselName});

  VesselInfo.fromJson(Map<String, dynamic> json) {
    vesselId = json['vesselId'];
    vesselName = json['vesselName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['vesselId'] = this.vesselId;
    data['vesselName'] = this.vesselName;
    return data;
  }
}

class TicketInfo {
  TicketDetails? ticketDetails;
  String? status;
  String? createdAt;

  TicketInfo({this.ticketDetails, this.status, this.createdAt});

  TicketInfo.fromJson(Map<String, dynamic> json) {
    ticketDetails = json['ticketDetails'] != null
        ? new TicketDetails.fromJson(json['ticketDetails'])
        : null;
    status = json['status'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.ticketDetails != null) {
      data['ticketDetails'] = this.ticketDetails!.toJson();
    }
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['code'] = this.code;
    return data;
  }
}

class InvoiceDetails {
  LabourDetails? labourDetails;
  Parts? parts;
  Fees? fees;
  Totals? totals;

  InvoiceDetails({this.labourDetails, this.parts, this.fees, this.totals});

  InvoiceDetails.fromJson(Map<String, dynamic> json) {
    labourDetails = json['labourDetails'] != null
        ? new LabourDetails.fromJson(json['labourDetails'])
        : null;
    parts = json['parts'] != null ? new Parts.fromJson(json['parts']) : null;
    fees = json['fees'] != null ? new Fees.fromJson(json['fees']) : null;
    totals =
    json['totals'] != null ? new Totals.fromJson(json['totals']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.labourDetails != null) {
      data['labourDetails'] = this.labourDetails!.toJson();
    }
    if (this.parts != null) {
      data['parts'] = this.parts!.toJson();
    }
    if (this.fees != null) {
      data['fees'] = this.fees!.toJson();
    }
    if (this.totals != null) {
      data['totals'] = this.totals!.toJson();
    }
    return data;
  }
}

class LabourDetails {
  num? hours;
  num? rate;
  num? total;

  LabourDetails({this.hours, this.rate, this.total});

  LabourDetails.fromJson(Map<String, dynamic> json) {
    hours = json['hours'];
    rate = json['rate'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['hours'] = this.hours;
    data['rate'] = this.rate;
    data['total'] = this.total;
    return data;
  }
}

class Parts {
  String? names;
  num? cost;
  num? count;

  Parts({this.names, this.cost, this.count});

  Parts.fromJson(Map<String, dynamic> json) {
    names = json['names'];
    cost = json['cost'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['names'] = this.names;
    data['cost'] = this.cost;
    data['count'] = this.count;
    return data;
  }
}

class Fees {
  num? travel;
  num? vat;
  num? vatAmount;

  Fees({this.travel, this.vat, this.vatAmount});

  Fees.fromJson(Map<String, dynamic> json) {
    travel = json['travel'];
    vat = json['vat'];
    vatAmount = json['vatAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['travel'] = this.travel;
    data['vat'] = this.vat;
    data['vatAmount'] = this.vatAmount;
    return data;
  }
}

class Totals {
  num? subtotal;
  num? vatAmount;
  num? grandTotal;

  Totals({this.subtotal, this.vatAmount, this.grandTotal});

  Totals.fromJson(Map<String, dynamic> json) {
    subtotal = json['subtotal'];
    vatAmount = json['vatAmount'];
    grandTotal = json['grandTotal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['subtotal'] = this.subtotal;
    data['vatAmount'] = this.vatAmount;
    data['grandTotal'] = this.grandTotal;
    return data;
  }
}


class TechnicianInfo {
  String? technicianId;

  TechnicianInfo({this.technicianId});

  TechnicianInfo.fromJson(Map<String, dynamic> json) {
    technicianId = json['technicianId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['technicianId'] = this.technicianId;
    return data;
  }
}

class PaymentStatus {
  String? status;
  String? lastUpdated;

  PaymentStatus({this.status, this.lastUpdated});

  PaymentStatus.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    lastUpdated = json['lastUpdated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['lastUpdated'] = this.lastUpdated;
    return data;
  }
}
