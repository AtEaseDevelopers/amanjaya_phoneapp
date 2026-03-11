import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetTaskTransferListEntity extends ApiListReturnedExecutor<void, List<GetTaskTransferListResponse>> {
  @override
  List<GetTaskTransferListResponse> decodeResult(List json) {
    return List.from(json).map((e) => GetTaskTransferListResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/task/listtranfer";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    Map<String, dynamic> response = await utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );

    String json = jsonEncode(response);

    return response;
  }
}

class GetTaskTransferListResponse {
  num? id;
  String? date;
  num? fromDriverId;
  num? toDriverId;
  num? taskId;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  Fromdriver? fromdriver;
  Fromdriver? todriver;
  Task? task;

  GetTaskTransferListResponse({this.id, this.date, this.fromDriverId, this.toDriverId, this.taskId, this.createdAt, this.updatedAt, this.deletedAt, this.fromdriver, this.todriver, this.task});

  GetTaskTransferListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    fromDriverId = json['from_driver_id'];
    toDriverId = json['to_driver_id'];
    taskId = json['task_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    fromdriver = json['fromdriver'] != null ? new Fromdriver.fromJson(json['fromdriver']) : null;
    todriver = json['todriver'] != null ? new Fromdriver.fromJson(json['todriver']) : null;
    task = json['task'] != null ? new Task.fromJson(json['task']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['date'] = this.date;
    data['from_driver_id'] = this.fromDriverId;
    data['to_driver_id'] = this.toDriverId;
    data['task_id'] = this.taskId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.fromdriver != null) {
      data['fromdriver'] = this.fromdriver!.toJson();
    }
    if (this.todriver != null) {
      data['todriver'] = this.todriver!.toJson();
    }
    if (this.task != null) {
      data['task'] = this.task!.toJson();
    }
    return data;
  }
}

class Fromdriver {
  num? id;
  String? name;

  Fromdriver({this.id, this.name});

  Fromdriver.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}

class Task {
  num? id;
  String? date;
  num? tripId;
  num? driverId;
  num? customerId;
  num? sequence;
  num? invoiceId;
  num? status;
  num? based;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  Customer? customer;

  Task({this.id, this.date, this.tripId, this.driverId, this.customerId, this.sequence, this.invoiceId, this.status, this.based, this.createdAt, this.updatedAt, this.deletedAt, this.customer});

  Task.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    tripId = json['trip_id'];
    driverId = json['driver_id'];
    customerId = json['customer_id'];
    sequence = json['sequence'];
    invoiceId = json['invoice_id'];
    status = json['status'];
    based = json['based'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    customer = json['customer'] != null ? new Customer.fromJson(json['customer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['date'] = this.date;
    data['trip_id'] = this.tripId;
    data['driver_id'] = this.driverId;
    data['customer_id'] = this.customerId;
    data['sequence'] = this.sequence;
    data['invoice_id'] = this.invoiceId;
    data['status'] = this.status;
    data['based'] = this.based;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    return data;
  }
}

class Customer {
  num? id;
  String? code;
  String? company;
  String? chineseName;
  num? paymentterm;
  String? group;
  num? agentId;
  num? supervisorId;
  String? phone;
  String? address;
  num? status;
  String? tin;
  String? sst;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? groupDescription;

  Customer({this.id, this.code, this.company, this.chineseName, this.paymentterm, this.group, this.agentId, this.supervisorId, this.phone, this.address, this.status, this.tin, this.sst, this.createdAt, this.updatedAt, this.deletedAt, this.groupDescription});

  Customer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    company = json['company'];
    chineseName = json['chinese_name'];
    paymentterm = json['paymentterm'];
    group = json['group'];
    agentId = json['agent_id'];
    supervisorId = json['supervisor_id'];
    phone = json['phone'];
    address = json['address'];
    status = json['status'];
    tin = json['tin'];
    sst = json['sst'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    groupDescription = json['GroupDescription'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['company'] = this.company;
    data['chinese_name'] = this.chineseName;
    data['paymentterm'] = this.paymentterm;
    data['group'] = this.group;
    data['agent_id'] = this.agentId;
    data['supervisor_id'] = this.supervisorId;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['status'] = this.status;
    data['tin'] = this.tin;
    data['sst'] = this.sst;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['GroupDescription'] = this.groupDescription;
    return data;
  }
}
