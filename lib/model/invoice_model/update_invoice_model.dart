class UpdateInvoiceModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  UpdateInvoiceModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  UpdateInvoiceModel.fromJson(Map<String, dynamic> json) {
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
  String? sId;
  String? clientUserId;
  String? technicianId;
  String? ticketId;
  int? iV;
  dynamic approvedAt;
  String? createdAt;
  String? invoiceNotes;
  dynamic isApproved;
  int? labourHours;
  dynamic labourRate;
  int? partCost;
  String? partNames;
  String? status;
  int? travelFee;
  String? updatedAt;
  int? vat;
  dynamic totalCost;
  int? subTotal;
  String? id;

  Data(
      {this.sId,
        this.clientUserId,
        this.technicianId,
        this.ticketId,
        this.iV,
        this.approvedAt,
        this.createdAt,
        this.invoiceNotes,
        this.isApproved,
        this.labourHours,
        this.labourRate,
        this.partCost,
        this.partNames,
        this.status,
        this.travelFee,
        this.updatedAt,
        this.vat,
        this.totalCost,
        this.subTotal,
        this.id});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    clientUserId = json['clientUserId'];
    technicianId = json['technicianId'];
    ticketId = json['ticketId'];
    iV = json['__v'];
    approvedAt = json['approvedAt'];
    createdAt = json['createdAt'];
    invoiceNotes = json['invoiceNotes'];
    isApproved = json['isApproved'];
    labourHours = json['labourHours'];
    labourRate = json['labourRate'];
    partCost = json['partCost'];
    partNames = json['partNames'];
    status = json['status'];
    travelFee = json['travelFee'];
    updatedAt = json['updatedAt'];
    vat = json['vat'];
    totalCost = json['totalCost'];
    subTotal = json['subTotal'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['clientUserId'] = clientUserId;
    data['technicianId'] = technicianId;
    data['ticketId'] = ticketId;
    data['__v'] = iV;
    data['approvedAt'] = approvedAt;
    data['createdAt'] = createdAt;
    data['invoiceNotes'] = invoiceNotes;
    data['isApproved'] = isApproved;
    data['labourHours'] = labourHours;
    data['labourRate'] = labourRate;
    data['partCost'] = partCost;
    data['partNames'] = partNames;
    data['status'] = status;
    data['travelFee'] = travelFee;
    data['updatedAt'] = updatedAt;
    data['vat'] = vat;
    data['totalCost'] = totalCost;
    data['subTotal'] = subTotal;
    data['id'] = id;
    return data;
  }
}
