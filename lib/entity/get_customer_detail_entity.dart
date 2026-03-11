import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetCustomerDetailEntity extends ApiDictReturnedExecutor<GetCustomerDetailRequest, GetCustomerDetailResponse> {
  @override
  GetCustomerDetailResponse decodeResult(Map<String, dynamic> json) {
    return GetCustomerDetailResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/customer/detail";

  @override
  Future<Map<String, dynamic>> run(GetCustomerDetailRequest request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "customer_id": request.customerId,
      },
    );

    String json = jsonEncode(response);
    return response;
  }
}

class GetCustomerDetailRequest {
  final String customerId;

  GetCustomerDetailRequest({required this.customerId});
}

class GetCustomerDetailResponse {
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
  List<Customerdetail>? customerdetail;
  String? groupDescription;

  GetCustomerDetailResponse({this.id, this.code, this.company, this.chineseName, this.paymentterm, this.group, this.agentId, this.supervisorId, this.phone, this.address, this.status, this.tin, this.sst, this.createdAt, this.updatedAt, this.deletedAt, this.customerdetail, this.groupDescription});

  GetCustomerDetailResponse.fromJson(Map<String, dynamic> json) {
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
    if (json['customerdetail'] != null) {
      customerdetail = <Customerdetail>[];
      json['customerdetail'].forEach((v) {
        customerdetail!.add(new Customerdetail.fromJson(v));
      });
    }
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
    if (this.customerdetail != null) {
      data['customerdetail'] = this.customerdetail!.map((v) => v.toJson()).toList();
    }
    data['GroupDescription'] = this.groupDescription;
    return data;
  }
}

class Customerdetail {
  String? date;
  num? id;
  String? type;
  String? name;
  num? amount;
  String? subname;
  int? isConverted;
  int? total_qty;
  int? fulfilled_qty;

  Customerdetail({
    this.date,
    this.id,
    this.type,
    this.name,
    this.amount,
    this.subname,
    this.isConverted,
    this.total_qty,
    this.fulfilled_qty
  });

  Customerdetail.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    id = json['id'];
    type = json['type'];
    name = json['name'];
    amount = double.tryParse(json['amount'].toString());
    subname = json['subname'];
    isConverted = json['is_converted'];
    total_qty = json['total_qty'];
    fulfilled_qty = json['fulfilled_qty'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['id'] = this.id;
    data['type'] = this.type;
    data['name'] = this.name;
    data['amount'] = this.amount;
    data['subname'] = this.subname;
    data['isConverted'] = this.isConverted;
    data['total_qty'] = this.total_qty;
    data['fulfilled_qty'] = this.fulfilled_qty;
    return data;
  }
}
