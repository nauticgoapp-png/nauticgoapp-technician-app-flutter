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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['statusCode'] = statusCode;
    data['codeMessage'] = codeMessage;
    data['message'] = message;
    return data;
  }
}
