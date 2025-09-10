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
    json['invoice'] != null ? Invoice.fromJson(json['invoice']) : null;
    clientInfo = json['clientInfo'] != null
        ? ClientInfo.fromJson(json['clientInfo'])
        : null;
    vesselInfo = json['vesselInfo'] != null
        ? VesselInfo.fromJson(json['vesselInfo'])
        : null;
    ticketInfo = json['ticketInfo'] != null
        ? TicketInfo.fromJson(json['ticketInfo'])
        : null;
    invoiceDetails = json['invoiceDetails'] != null
        ? InvoiceDetails.fromJson(json['invoiceDetails'])
        : null;
    technicianInfo = json['technicianInfo'] != null
        ? TechnicianInfo.fromJson(json['technicianInfo'])
        : null;
    paymentStatus = json['paymentStatus'] != null
        ? PaymentStatus.fromJson(json['paymentStatus'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (invoice != null) {
      data['invoice'] = invoice!.toJson();
    }
    if (clientInfo != null) {
      data['clientInfo'] = clientInfo!.toJson();
    }
    if (vesselInfo != null) {
      data['vesselInfo'] = vesselInfo!.toJson();
    }
    if (ticketInfo != null) {
      data['ticketInfo'] = ticketInfo!.toJson();
    }
    if (invoiceDetails != null) {
      data['invoiceDetails'] = invoiceDetails!.toJson();
    }
    if (technicianInfo != null) {
      data['technicianInfo'] = technicianInfo!.toJson();
    }
    if (paymentStatus != null) {
      data['paymentStatus'] = paymentStatus!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['invoiceNumber'] = invoiceNumber;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['invoiceNotes'] = invoiceNotes;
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
    json['address'] != null ? Address.fromJson(json['address']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['fullname'] = fullname;
    data['email'] = email;
    data['phoneNumber'] = phoneNumber;
    if (address != null) {
      data['address'] = address!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    data['postalCode'] = postalCode;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['vesselId'] = vesselId;
    data['vesselName'] = vesselName;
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
        ? TicketDetails.fromJson(json['ticketDetails'])
        : null;
    status = json['status'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (ticketDetails != null) {
      data['ticketDetails'] = ticketDetails!.toJson();
    }
    data['status'] = status;
    data['createdAt'] = createdAt;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['code'] = code;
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
        ? LabourDetails.fromJson(json['labourDetails'])
        : null;
    parts = json['parts'] != null ? Parts.fromJson(json['parts']) : null;
    fees = json['fees'] != null ? Fees.fromJson(json['fees']) : null;
    totals =
    json['totals'] != null ? Totals.fromJson(json['totals']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (labourDetails != null) {
      data['labourDetails'] = labourDetails!.toJson();
    }
    if (parts != null) {
      data['parts'] = parts!.toJson();
    }
    if (fees != null) {
      data['fees'] = fees!.toJson();
    }
    if (totals != null) {
      data['totals'] = totals!.toJson();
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
    data['hours'] = hours;
    data['rate'] = rate;
    data['total'] = total;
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
    data['names'] = names;
    data['cost'] = cost;
    data['count'] = count;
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
    data['travel'] = travel;
    data['vat'] = vat;
    data['vatAmount'] = vatAmount;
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
    data['subtotal'] = subtotal;
    data['vatAmount'] = vatAmount;
    data['grandTotal'] = grandTotal;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['technicianId'] = technicianId;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['lastUpdated'] = lastUpdated;
    return data;
  }
}
