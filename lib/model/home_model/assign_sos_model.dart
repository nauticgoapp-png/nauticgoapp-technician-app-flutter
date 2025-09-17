class AssignedSosList {
  bool? success;
  int? statusCode;
  String? codeMessage;
  String? message;
  Data? data;

  AssignedSosList(
      {this.success,
        this.statusCode,
        this.codeMessage,
        this.message,
        this.data});

  AssignedSosList.fromJson(Map<String, dynamic> json) {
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
  List<SosList>? sosList;
  Pagination? pagination;

  Data({this.sosList, this.pagination});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['sosList'] != null) {
      sosList = <SosList>[];
      json['sosList'].forEach((v) {
        sosList!.add(new SosList.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.sosList != null) {
      data['sosList'] = this.sosList!.map((v) => v.toJson()).toList();
    }
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    return data;
  }
}

class SosList {
  String? sosId;
  String? status;
  String? description;
  String? severity;
  Client? client;
  Location? location;
  Assignment? assignment;
  Timestamps? timestamps;

  SosList(
      {this.sosId,
        this.status,
        this.description,
        this.severity,
        this.client,
        this.location,
        this.assignment,
        this.timestamps});

  SosList.fromJson(Map<String, dynamic> json) {
    sosId = json['sosId'];
    status = json['status'];
    description = json['description'];
    severity = json['severity'];
    client =
    json['client'] != null ? new Client.fromJson(json['client']) : null;
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
    assignment = json['assignment'] != null
        ? new Assignment.fromJson(json['assignment'])
        : null;
    timestamps = json['timestamps'] != null
        ? new Timestamps.fromJson(json['timestamps'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sosId'] = this.sosId;
    data['status'] = this.status;
    data['description'] = this.description;
    data['severity'] = this.severity;
    if (this.client != null) {
      data['client'] = this.client!.toJson();
    }
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    if (this.assignment != null) {
      data['assignment'] = this.assignment!.toJson();
    }
    if (this.timestamps != null) {
      data['timestamps'] = this.timestamps!.toJson();
    }
    return data;
  }
}

class Client {
  String? name;
  dynamic phone;
  dynamic email;

  Client({this.name, this.phone, this.email});

  Client.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['phone'] = this.phone;
    data['email'] = this.email;
    return data;
  }
}

class Location {
  String? city;
  String? state;
  String? country;
  String? address;
  Coordinates? coordinates;

  Location(
      {this.city, this.state, this.country, this.address, this.coordinates});

  Location.fromJson(Map<String, dynamic> json) {
    city = json['city'];
    state = json['state'];
    country = json['country'];
    address = json['address'];
    coordinates = json['coordinates'] != null
        ? new Coordinates.fromJson(json['coordinates'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['city'] = this.city;
    data['state'] = this.state;
    data['country'] = this.country;
    data['address'] = this.address;
    if (this.coordinates != null) {
      data['coordinates'] = this.coordinates!.toJson();
    }
    return data;
  }
}

class Coordinates {
  double? latitude;
  double? longitude;

  Coordinates({this.latitude, this.longitude});

  Coordinates.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    return data;
  }
}

class Assignment {
  String? assignedAt;
  dynamic etaMinutes;

  Assignment({this.assignedAt, this.etaMinutes});

  Assignment.fromJson(Map<String, dynamic> json) {
    assignedAt = json['assignedAt'];
    etaMinutes = json['etaMinutes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assignedAt'] = this.assignedAt;
    data['etaMinutes'] = this.etaMinutes;
    return data;
  }
}

class Timestamps {
  String? createdAt;
  String? updatedAt;

  Timestamps({this.createdAt, this.updatedAt});

  Timestamps.fromJson(Map<String, dynamic> json) {
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class Pagination {
  int? page;
  int? limit;
  int? totalRecords;
  int? totalPages;
  bool? hasNextPage;
  bool? hasPrevPage;

  Pagination(
      {this.page,
        this.limit,
        this.totalRecords,
        this.totalPages,
        this.hasNextPage,
        this.hasPrevPage});

  Pagination.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    limit = json['limit'];
    totalRecords = json['totalRecords'];
    totalPages = json['totalPages'];
    hasNextPage = json['hasNextPage'];
    hasPrevPage = json['hasPrevPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['limit'] = this.limit;
    data['totalRecords'] = this.totalRecords;
    data['totalPages'] = this.totalPages;
    data['hasNextPage'] = this.hasNextPage;
    data['hasPrevPage'] = this.hasPrevPage;
    return data;
  }
}
