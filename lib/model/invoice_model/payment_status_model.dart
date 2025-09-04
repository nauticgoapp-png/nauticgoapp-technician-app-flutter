class PaymentStatusModel {
	bool? success;
	int? statusCode;
	String? codeMessage;
	String? message;
	Data? data;

	PaymentStatusModel({this.success, this.statusCode, this.codeMessage, this.message, this.data});

	PaymentStatusModel.fromJson(Map<String, dynamic> json) {
		success = json['success'];
		statusCode = json['statusCode'];
		codeMessage = json['codeMessage'];
		message = json['message'];
		data = json['data'] != null ? Data.fromJson(json['data']) : null;
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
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
	InvoiceDetails? invoiceDetails;
	IssueDetails? issueDetails;
	ClientInfo? clientInfo;
	VesselInfo? vesselInfo;
	TechnicianInfo? technicianInfo;
	FinancialDetails? financialDetails;
	Timeline? timeline;

	Data(
			{this.invoiceDetails,
				this.issueDetails,
				this.clientInfo,
				this.vesselInfo,
				this.technicianInfo,
				this.financialDetails,
				this.timeline});

	Data.fromJson(Map<String, dynamic> json) {
		invoiceDetails = json['invoiceDetails'] != null ? InvoiceDetails.fromJson(json['invoiceDetails']) : null;
		issueDetails = json['issueDetails'] != null ? IssueDetails.fromJson(json['issueDetails']) : null;
		clientInfo = json['clientInfo'] != null ? ClientInfo.fromJson(json['clientInfo']) : null;
		vesselInfo = json['vesselInfo'] != null ? VesselInfo.fromJson(json['vesselInfo']) : null;
		technicianInfo = json['technicianInfo'] != null ? TechnicianInfo.fromJson(json['technicianInfo']) : null;
		financialDetails = json['financialDetails'] != null ? FinancialDetails.fromJson(json['financialDetails']) : null;
		timeline = json['timeline'] != null ? Timeline.fromJson(json['timeline']) : null;
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		if (invoiceDetails != null) data['invoiceDetails'] = invoiceDetails!.toJson();
		if (issueDetails != null) data['issueDetails'] = issueDetails!.toJson();
		if (clientInfo != null) data['clientInfo'] = clientInfo!.toJson();
		if (vesselInfo != null) data['vesselInfo'] = vesselInfo!.toJson();
		if (technicianInfo != null) data['technicianInfo'] = technicianInfo!.toJson();
		if (financialDetails != null) data['financialDetails'] = financialDetails!.toJson();
		if (timeline != null) data['timeline'] = timeline!.toJson();
		return data;
	}
}

class InvoiceDetails {
	String? sId;
	String? invoiceNumber;
	String? status;
	String? createdAt;
	String? updatedAt;
	String? invoiceNotes;
	String? paymentTerms;

	InvoiceDetails({this.sId, this.invoiceNumber, this.status, this.createdAt, this.updatedAt, this.invoiceNotes, this.paymentTerms});

	InvoiceDetails.fromJson(Map<String, dynamic> json) {
		sId = json['_id'];
		invoiceNumber = json['invoiceNumber'];
		status = json['status'];
		createdAt = json['createdAt'];
		updatedAt = json['updatedAt'];
		invoiceNotes = json['invoiceNotes'];
		paymentTerms = json['paymentTerms'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		data['_id'] = sId;
		data['invoiceNumber'] = invoiceNumber;
		data['status'] = status;
		data['createdAt'] = createdAt;
		data['updatedAt'] = updatedAt;
		data['invoiceNotes'] = invoiceNotes;
		data['paymentTerms'] = paymentTerms;
		return data;
	}
}

class IssueDetails {
	String? reportDate;
	String? issueDescription;
	String? status;
	Location? location;
	List<Attachments>? attachments;

	IssueDetails({this.reportDate, this.issueDescription, this.status, this.location, this.attachments});

	IssueDetails.fromJson(Map<String, dynamic> json) {
		reportDate = json['reportDate'];
		issueDescription = json['issueDescription'];
		status = json['status'];
		location = json['location'] != null ? Location.fromJson(json['location']) : null;
		if (json['attachments'] != null) {
			attachments = [];
			json['attachments'].forEach((v) {
				attachments!.add(Attachments.fromJson(v));
			});
		}
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		data['reportDate'] = reportDate;
		data['issueDescription'] = issueDescription;
		data['status'] = status;
		if (location != null) data['location'] = location!.toJson();
		if (attachments != null) data['attachments'] = attachments!.map((v) => v.toJson()).toList();
		return data;
	}
}

class Location {
	Map<String, dynamic>? coordinates;

	Location({this.coordinates});

	Location.fromJson(Map<String, dynamic> json) {
		coordinates = json['coordinates'] != null ? Map<String, dynamic>.from(json['coordinates']) : null;
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		if (coordinates != null) data['coordinates'] = coordinates;
		return data;
	}
}

class Attachments {
	String? originalName;
	String? filename;
	String? uploadedPath;
	String? fileType;
	int? fileSize;
	String? uploadedAt;
	String? sId;

	Attachments({this.originalName, this.filename, this.uploadedPath, this.fileType, this.fileSize, this.uploadedAt, this.sId});

	Attachments.fromJson(Map<String, dynamic> json) {
		originalName = json['originalName'];
		filename = json['filename'];
		uploadedPath = json['uploadedPath'];
		fileType = json['fileType'];
		fileSize = json['fileSize'];
		uploadedAt = json['uploadedAt'];
		sId = json['_id'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		data['originalName'] = originalName;
		data['filename'] = filename;
		data['uploadedPath'] = uploadedPath;
		data['fileType'] = fileType;
		data['fileSize'] = fileSize;
		data['uploadedAt'] = uploadedAt;
		data['_id'] = sId;
		return data;
	}
}

class ClientInfo {
	String? userId;
	String? fullname;
	String? email;
	String? phoneNumber;
	Address? address;

	ClientInfo({this.userId, this.fullname, this.email, this.phoneNumber, this.address});

	ClientInfo.fromJson(Map<String, dynamic> json) {
		userId = json['userId'];
		fullname = json['fullname'];
		email = json['email'];
		phoneNumber = json['phoneNumber'];
		address = json['address'] != null ? Address.fromJson(json['address']) : null;
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		data['userId'] = userId;
		data['fullname'] = fullname;
		data['email'] = email;
		data['phoneNumber'] = phoneNumber;
		if (address != null) data['address'] = address!.toJson();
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
		final Map<String, dynamic> data = {};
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
		final Map<String, dynamic> data = {};
		data['vesselId'] = vesselId;
		data['vesselName'] = vesselName;
		return data;
	}
}

class TechnicianInfo {
	String? technicianId;
	String? fullname;
	String? email;
	String? phoneNumber;

	TechnicianInfo({this.technicianId, this.fullname, this.email, this.phoneNumber});

	TechnicianInfo.fromJson(Map<String, dynamic> json) {
		technicianId = json['technicianId'];
		fullname = json['fullname'];
		email = json['email'];
		phoneNumber = json['phoneNumber'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		data['technicianId'] = technicianId;
		data['fullname'] = fullname;
		data['email'] = email;
		data['phoneNumber'] = phoneNumber;
		return data;
	}
}

class FinancialDetails {
	LabourDetails? labourDetails;
	Parts? parts;
	Fees? fees;
	Totals? totals;
	PaymentStatus? paymentStatus;

	FinancialDetails({this.labourDetails, this.parts, this.fees, this.totals, this.paymentStatus});

	FinancialDetails.fromJson(Map<String, dynamic> json) {
		labourDetails = json['labourDetails'] != null ? LabourDetails.fromJson(json['labourDetails']) : null;
		parts = json['parts'] != null ? Parts.fromJson(json['parts']) : null;
		fees = json['fees'] != null ? Fees.fromJson(json['fees']) : null;
		totals = json['totals'] != null ? Totals.fromJson(json['totals']) : null;
		paymentStatus = json['paymentStatus'] != null ? PaymentStatus.fromJson(json['paymentStatus']) : null;
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		if (labourDetails != null) data['labourDetails'] = labourDetails!.toJson();
		if (parts != null) data['parts'] = parts!.toJson();
		if (fees != null) data['fees'] = fees!.toJson();
		if (totals != null) data['totals'] = totals!.toJson();
		if (paymentStatus != null) data['paymentStatus'] = paymentStatus!.toJson();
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

class PaymentStatus {
	String? currentStatus;
	String? lastUpdated;
	dynamic dueDate;
	bool? isOverdue;
	int? daysOverdue;
	List<dynamic>? paymentHistory;

	PaymentStatus({this.currentStatus, this.lastUpdated, this.dueDate, this.isOverdue, this.daysOverdue, this.paymentHistory});

	PaymentStatus.fromJson(Map<String, dynamic> json) {
		currentStatus = json['currentStatus'];
		lastUpdated = json['lastUpdated'];
		dueDate = json['dueDate'];
		isOverdue = json['isOverdue'];
		daysOverdue = json['daysOverdue'];
		paymentHistory = json['paymentHistory'] != null ? List<dynamic>.from(json['paymentHistory']) : [];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		data['currentStatus'] = currentStatus;
		data['lastUpdated'] = lastUpdated;
		data['dueDate'] = dueDate;
		data['isOverdue'] = isOverdue;
		data['daysOverdue'] = daysOverdue;
		data['paymentHistory'] = paymentHistory;
		return data;
	}
}

class Timeline {
	String? issueReported;
	String? invoiceCreated;
	String? invoiceUpdated;

	Timeline({this.issueReported, this.invoiceCreated, this.invoiceUpdated});

	Timeline.fromJson(Map<String, dynamic> json) {
		issueReported = json['issueReported'];
		invoiceCreated = json['invoiceCreated'];
		invoiceUpdated = json['invoiceUpdated'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = {};
		data['issueReported'] = issueReported;
		data['invoiceCreated'] = invoiceCreated;
		data['invoiceUpdated'] = invoiceUpdated;
		return data;
	}
}
