// class InvoiceDetailModel {
//   bool? success;
//   int? statusCode;
//   String? codeMessage;
//   String? message;
//   Data? data;
//
//   InvoiceDetailModel(
//       {this.success,
//         this.statusCode,
//         this.codeMessage,
//         this.message,
//         this.data});
//
//   InvoiceDetailModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     statusCode = json['statusCode'];
//     codeMessage = json['codeMessage'];
//     message = json['message'];
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['statusCode'] = this.statusCode;
//     data['codeMessage'] = this.codeMessage;
//     data['message'] = this.message;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }
//
// class Data {
//   String? sId;
//   String? clientUserId;
//   String? technicianId;
//   String? ticketId;
//   int? iV;
//   dynamic approvedAt;
//   String? createdAt;
//   String? invoiceNotes;
//   dynamic isApproved;
//   int? labourHours;
//   int? labourRate;
//   int? partCost;
//   String? partNames;
//   String? status;
//   int? travelFee;
//   String? updatedAt;
//   int? vat;
//   double? totalCost;
//   int? subTotal;
//   String? id;
//
//   Data(
//       {this.sId,
//         this.clientUserId,
//         this.technicianId,
//         this.ticketId,
//         this.iV,
//         this.approvedAt,
//         this.createdAt,
//         this.invoiceNotes,
//         this.isApproved,
//         this.labourHours,
//         this.labourRate,
//         this.partCost,
//         this.partNames,
//         this.status,
//         this.travelFee,
//         this.updatedAt,
//         this.vat,
//         this.totalCost,
//         this.subTotal,
//         this.id});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     clientUserId = json['clientUserId'];
//     technicianId = json['technicianId'];
//     ticketId = json['ticketId'];
//     iV = json['__v'];
//     approvedAt = json['approvedAt'];
//     createdAt = json['createdAt'];
//     invoiceNotes = json['invoiceNotes'];
//     isApproved = json['isApproved'];
//     labourHours = json['labourHours'];
//     labourRate = json['labourRate'];
//     partCost = json['partCost'];
//     partNames = json['partNames'];
//     status = json['status'];
//     travelFee = json['travelFee'];
//     updatedAt = json['updatedAt'];
//     vat = json['vat'];
//     totalCost = json['totalCost'];
//     subTotal = json['subTotal'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['_id'] = this.sId;
//     data['clientUserId'] = this.clientUserId;
//     data['technicianId'] = this.technicianId;
//     data['ticketId'] = this.ticketId;
//     data['__v'] = this.iV;
//     data['approvedAt'] = this.approvedAt;
//     data['createdAt'] = this.createdAt;
//     data['invoiceNotes'] = this.invoiceNotes;
//     data['isApproved'] = this.isApproved;
//     data['labourHours'] = this.labourHours;
//     data['labourRate'] = this.labourRate;
//     data['partCost'] = this.partCost;
//     data['partNames'] = this.partNames;
//     data['status'] = this.status;
//     data['travelFee'] = this.travelFee;
//     data['updatedAt'] = this.updatedAt;
//     data['vat'] = this.vat;
//     data['totalCost'] = this.totalCost;
//     data['subTotal'] = this.subTotal;
//     data['id'] = this.id;
//     return data;
//   }
// }
