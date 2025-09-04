class ErrorRegisterDocModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;

  ErrorRegisterDocModel(
      {this.success, this.statusCode, this.codeMessage, this.message});

  ErrorRegisterDocModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    codeMessage = json['codeMessage'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['statusCode'] = this.statusCode;
    data['codeMessage'] = this.codeMessage;
    data['message'] = this.message;
    return data;
  }
}
