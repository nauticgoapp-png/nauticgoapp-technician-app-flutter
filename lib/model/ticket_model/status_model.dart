class StatusModel {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  StatusModel(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  StatusModel.fromJson(Map<String, dynamic> json) {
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
  String? ticketId;
  dynamic eta;
  dynamic diagnosisNote;
  List<StatusHistory>? statusHistory;
  BeforeAfterUploads? beforeAfterUploads;

  Data(
      {this.ticketId,
        this.eta,
        this.diagnosisNote,
        this.statusHistory,
        this.beforeAfterUploads});

  Data.fromJson(Map<String, dynamic> json) {
    ticketId = json['ticketId'];
    eta = json['eta'];
    diagnosisNote = json['diagnosisNote'];
    if (json['statusHistory'] != null) {
      statusHistory = <StatusHistory>[];
      json['statusHistory'].forEach((v) {
        statusHistory!.add(new StatusHistory.fromJson(v));
      });
    }
    beforeAfterUploads = json['beforeAfterUploads'] != null
        ? new BeforeAfterUploads.fromJson(json['beforeAfterUploads'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ticketId'] = this.ticketId;
    data['eta'] = this.eta;
    data['diagnosisNote'] = this.diagnosisNote;
    if (this.statusHistory != null) {
      data['statusHistory'] =
          this.statusHistory!.map((v) => v.toJson()).toList();
    }
    if (this.beforeAfterUploads != null) {
      data['beforeAfterUploads'] = this.beforeAfterUploads!.toJson();
    }
    return data;
  }
}

class StatusHistory {
  String? status;
  bool? completed;

  StatusHistory({this.status, this.completed});

  StatusHistory.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    completed = json['completed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['completed'] = this.completed;
    return data;
  }
}

class BeforeAfterUploads {
  List<String>? before;
  List<String>? after;

  BeforeAfterUploads({this.before, this.after});

  BeforeAfterUploads.fromJson(Map<String, dynamic> json) {
    before = json['before'] != null ? List<String>.from(json['before']) : [];
    after = json['after'] != null ? List<String>.from(json['after']) : [];
  }

  Map<String, dynamic> toJson() {
    return {
      'before': before,
      'after': after,
    };
  }
}

