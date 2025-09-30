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
  List<SosList>? sosList;
  Pagination? pagination;

  Data({this.sosList, this.pagination});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['sosList'] != null) {
      sosList = <SosList>[];
      json['sosList'].forEach((v) {
        sosList!.add(SosList.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (sosList != null) {
      data['sosList'] = sosList!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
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
    json['client'] != null ? Client.fromJson(json['client']) : null;
    location = json['location'] != null
        ? Location.fromJson(json['location'])
        : null;
    assignment = json['assignment'] != null
        ? Assignment.fromJson(json['assignment'])
        : null;
    timestamps = json['timestamps'] != null
        ? Timestamps.fromJson(json['timestamps'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sosId'] = sosId;
    data['status'] = status;
    data['description'] = description;
    data['severity'] = severity;
    if (client != null) {
      data['client'] = client!.toJson();
    }
    if (location != null) {
      data['location'] = location!.toJson();
    }
    if (assignment != null) {
      data['assignment'] = assignment!.toJson();
    }
    if (timestamps != null) {
      data['timestamps'] = timestamps!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['phone'] = phone;
    data['email'] = email;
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
        ? Coordinates.fromJson(json['coordinates'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    data['address'] = address;
    if (coordinates != null) {
      data['coordinates'] = coordinates!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['assignedAt'] = assignedAt;
    data['etaMinutes'] = etaMinutes;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['page'] = page;
    data['limit'] = limit;
    data['totalRecords'] = totalRecords;
    data['totalPages'] = totalPages;
    data['hasNextPage'] = hasNextPage;
    data['hasPrevPage'] = hasPrevPage;
    return data;
  }
}
