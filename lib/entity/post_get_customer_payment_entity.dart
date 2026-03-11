import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostGetCustomerPaymentEntity extends ApiDictReturnedExecutor<PostGetCustomerPaymentRequest, PostGetCustomerPaymentResponse> {
  @override
  PostGetCustomerPaymentResponse decodeResult(Map<String, dynamic> json) {
    return PostGetCustomerPaymentResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/customer/payment";

  @override
  Future<Map<String, dynamic>> run(PostGetCustomerPaymentRequest request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "customer_id": request.customerId,
        "payment_id": request.paymentId,
      },
    );

    String json = jsonEncode(response);

    return response;
  }
}

class PostGetCustomerPaymentRequest {
  final String customerId;
  final String paymentId;

  PostGetCustomerPaymentRequest({required this.customerId, required this.paymentId});
}

class PostGetCustomerPaymentResponse {
  num? id;
  num? invoiceId;
  num? type;
  String? chequeno;
  num? customerId;
  num? amount;
  num? status;
  String? attachment;
  num? driverId;
  num? userId;
  String? approveBy;
  String? approveAt;
  String? remark;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  num? newcredit;
  Customer? customer;

  PostGetCustomerPaymentResponse(
      {this.id,
        this.invoiceId,
        this.type,
        this.chequeno,
        this.customerId,
        this.amount,
        this.status,
        this.attachment,
        this.driverId,
        this.userId,
        this.approveBy,
        this.approveAt,
        this.remark,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.newcredit,
        this.customer});

  PostGetCustomerPaymentResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceId = json['invoice_id'];
    type = json['type'];
    chequeno = json['chequeno'];
    customerId = json['customer_id'];
    amount = json['amount'];
    status = json['status'];
    attachment = json['attachment'];
    driverId = json['driver_id'];
    userId = json['user_id'];
    approveBy = json['approve_by'];
    approveAt = json['approve_at'];
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    newcredit = json['newcredit'];
    customer = json['customer'] != null
        ? new Customer.fromJson(json['customer'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['invoice_id'] = this.invoiceId;
    data['type'] = this.type;
    data['chequeno'] = this.chequeno;
    data['customer_id'] = this.customerId;
    data['amount'] = this.amount;
    data['status'] = this.status;
    data['attachment'] = this.attachment;
    data['driver_id'] = this.driverId;
    data['user_id'] = this.userId;
    data['approve_by'] = this.approveBy;
    data['approve_at'] = this.approveAt;
    data['remark'] = this.remark;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['newcredit'] = this.newcredit;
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

  Customer(
      {this.id,
        this.code,
        this.company,
        this.chineseName,
        this.paymentterm,
        this.group,
        this.agentId,
        this.supervisorId,
        this.phone,
        this.address,
        this.status,
        this.tin,
        this.sst,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.groupDescription});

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
