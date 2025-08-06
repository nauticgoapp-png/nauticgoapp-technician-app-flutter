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
  int? assignedTicketCount;
  int? invoiceCount;

  Data({this.assignedTicketCount, this.invoiceCount});

  Data.fromJson(Map<String, dynamic> json) {
    assignedTicketCount = json['assignedTicketCount'];
    invoiceCount = json['invoiceCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assignedTicketCount'] = this.assignedTicketCount;
    data['invoiceCount'] = this.invoiceCount;
    return data;
  }
}
