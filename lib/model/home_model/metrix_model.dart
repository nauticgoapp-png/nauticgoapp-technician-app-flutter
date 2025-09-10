class MatrixModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  MatrixModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  MatrixModel.fromJson(Map<String, dynamic> json) {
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
  int? assignedTicketCount;
  int? invoiceCount;

  Data({this.assignedTicketCount, this.invoiceCount});

  Data.fromJson(Map<String, dynamic> json) {
    assignedTicketCount = json['assignedTicketCount'];
    invoiceCount = json['invoiceCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['assignedTicketCount'] = assignedTicketCount;
    data['invoiceCount'] = invoiceCount;
    return data;
  }
}
