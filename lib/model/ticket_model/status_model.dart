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
  String? ticketId;
  String? eta;
  String? diagnosisNote;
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
        statusHistory!.add(StatusHistory.fromJson(v));
      });
    }
    beforeAfterUploads = json['beforeAfterUploads'] != null
        ? BeforeAfterUploads.fromJson(json['beforeAfterUploads'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ticketId'] = ticketId;
    data['eta'] = eta;
    data['diagnosisNote'] = diagnosisNote;
    if (statusHistory != null) {
      data['statusHistory'] =
          statusHistory!.map((v) => v.toJson()).toList();
    }
    if (beforeAfterUploads != null) {
      data['beforeAfterUploads'] = beforeAfterUploads!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['completed'] = completed;
    return data;
  }
}

class BeforeAfterUploads {
  List<Before>? before;
  List<After>? after;

  BeforeAfterUploads({this.before, this.after});

  BeforeAfterUploads.fromJson(Map<String, dynamic> json) {
    if (json['before'] != null) {
      before = <Before>[];
      json['before'].forEach((v) {
        before!.add(Before.fromJson(v));
      });
    }
    if (json['after'] != null) {
      after = <After>[];
      json['after'].forEach((v) {
        after!.add(After.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (before != null) {
      data['before'] = before!.map((v) => v.toJson()).toList();
    }
    if (after != null) {
      data['after'] = after!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Before {
  String? originalName;
  String? filename;
  String? uploadedPath;
  String? url;

  Before({this.originalName, this.filename, this.uploadedPath, this.url});

  Before.fromJson(Map<String, dynamic> json) {
    originalName = json['originalName'];
    filename = json['filename'];
    uploadedPath = json['uploadedPath'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['originalName'] = originalName;
    data['filename'] = filename;
    data['uploadedPath'] = uploadedPath;
    data['url'] = url;
    return data;
  }
}

class After {
  String? originalName;
  String? filename;
  String? uploadedPath;
  String? url;

  After({this.originalName, this.filename, this.uploadedPath, this.url});

  After.fromJson(Map<String, dynamic> json) {
    originalName = json['originalName'];
    filename = json['filename'];
    uploadedPath = json['uploadedPath'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['originalName'] = originalName;
    data['filename'] = filename;
    data['uploadedPath'] = uploadedPath;
    data['url'] = url;
    return data;
  }
}
