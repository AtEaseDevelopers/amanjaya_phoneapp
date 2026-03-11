import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostGetCustomerInvoiceEntity extends ApiDictReturnedExecutor<PostGetCustomerInvoiceRequest, PostGetCustomerInvoiceResponse> {
  @override
  PostGetCustomerInvoiceResponse decodeResult(Map<String, dynamic> json) {
    return PostGetCustomerInvoiceResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/customer/invoice";

  @override
  Future<Map<String, dynamic>> run(PostGetCustomerInvoiceRequest request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "customer_id": request.customerId,
        "invoice_id": request.invoiceId,
      },
    );

    String json = jsonEncode(response);
    return response;
  }
}

class PostGetCustomerInvoiceRequest {
  final String customerId;
  final String invoiceId;

  PostGetCustomerInvoiceRequest({required this.customerId, required this.invoiceId});
}
class PostGetCustomerInvoiceResponse {
  num? id;
  String? invoiceno;
  String? date;
  num? customerId;
  num? driverId;
  num? kelindanId;
  num? agentId;
  num? supervisorId;
  num? paymentterm;
  String? chequeno;
  num? status;
  String? xeroStatus;
  String? remark;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  num? newcredit;
  List<Invoicedetail>? invoicedetail;
  Customer? customer;
  Driver? driver;
  List<Invoicepayment>? invoicepayment;

  PostGetCustomerInvoiceResponse(
      {this.id,
        this.invoiceno,
        this.date,
        this.customerId,
        this.driverId,
        this.kelindanId,
        this.agentId,
        this.supervisorId,
        this.paymentterm,
        this.chequeno,
        this.status,
        this.xeroStatus,
        this.remark,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.newcredit,
        this.invoicedetail,
        this.customer,
        this.driver,
        this.invoicepayment});

  PostGetCustomerInvoiceResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceno = json['invoiceno'];
    date = json['date'];
    customerId = json['customer_id'];
    driverId = json['driver_id'];
    kelindanId = json['kelindan_id'];
    agentId = json['agent_id'];
    supervisorId = json['supervisor_id'];
    paymentterm = json['paymentterm'];
    chequeno = json['chequeno'];
    status = json['status'];
    xeroStatus = json['xero_status'];
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    newcredit = double.tryParse(json['newcredit'].toString());
    if (json['invoicedetail'] != null) {
      invoicedetail = <Invoicedetail>[];
      json['invoicedetail'].forEach((v) {
        invoicedetail!.add(new Invoicedetail.fromJson(v));
      });
    }
    customer = json['customer'] != null
        ? new Customer.fromJson(json['customer'])
        : null;
    driver =
    json['driver'] != null ? new Driver.fromJson(json['driver']) : null;
    if (json['invoicepayment'] != null) {
      invoicepayment = <Invoicepayment>[];
      json['invoicepayment'].forEach((v) {
        invoicepayment!.add(new Invoicepayment.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['invoiceno'] = this.invoiceno;
    data['date'] = this.date;
    data['customer_id'] = this.customerId;
    data['driver_id'] = this.driverId;
    data['kelindan_id'] = this.kelindanId;
    data['agent_id'] = this.agentId;
    data['supervisor_id'] = this.supervisorId;
    data['paymentterm'] = this.paymentterm;
    data['chequeno'] = this.chequeno;
    data['status'] = this.status;
    data['xero_status'] = this.xeroStatus;
    data['remark'] = this.remark;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['newcredit'] = this.newcredit;
    if (this.invoicedetail != null) {
      data['invoicedetail'] =
          this.invoicedetail!.map((v) => v.toJson()).toList();
    }
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    if (this.driver != null) {
      data['driver'] = this.driver!.toJson();
    }
    if (this.invoicepayment != null) {
      data['invoicepayment'] =
          this.invoicepayment!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Invoicedetail {
  num? id;
  num? invoiceId;
  num? productId;
  num? quantity;
  num? price;
  num? totalprice;
  String? remark;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  Product? product;

  Invoicedetail(
      {this.id,
        this.invoiceId,
        this.productId,
        this.quantity,
        this.price,
        this.totalprice,
        this.remark,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.product});

  Invoicedetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceId = json['invoice_id'];
    productId = json['product_id'];
    quantity = json['quantity'];
    price = double.tryParse(json['price'].toString());
    totalprice = double.tryParse(json['totalprice'].toString());
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    product =
    json['product'] != null ? new Product.fromJson(json['product']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['invoice_id'] = this.invoiceId;
    data['product_id'] = this.productId;
    data['quantity'] = this.quantity;
    data['price'] = this.price;
    data['totalprice'] = this.totalprice;
    data['remark'] = this.remark;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    return data;
  }
}

class Product {
  num? id;
  String? code;
  String? name;
  num? price;
  num? status;
  num? type;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Product(
      {this.id,
        this.code,
        this.name,
        this.price,
        this.status,
        this.type,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    price = json['price'];
    status = json['status'];
    type = json['type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name'] = this.name;
    data['price'] = this.price;
    data['status'] = this.status;
    data['type'] = this.type;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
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

class Driver {
  num? id;
  String? employeeid;
  String? name;
  String? ic;
  String? phone;
  String? commissionrate;
  String? bankdetails1;
  String? bankdetails2;
  String? firstvaccine;
  String? secondvaccine;
  num? temperature;
  num? status;
  String? remark;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? session;
  String? invoiceRunningnumber;

  Driver(
      {this.id,
        this.employeeid,
        this.name,
        this.ic,
        this.phone,
        this.commissionrate,
        this.bankdetails1,
        this.bankdetails2,
        this.firstvaccine,
        this.secondvaccine,
        this.temperature,
        this.status,
        this.remark,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.session,
        this.invoiceRunningnumber});

  Driver.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeid = json['employeeid'];
    name = json['name'];
    ic = json['ic'];
    phone = json['phone'];
    commissionrate = json['commissionrate'];
    bankdetails1 = json['bankdetails1'];
    bankdetails2 = json['bankdetails2'];
    firstvaccine = json['firstvaccine'];
    secondvaccine = json['secondvaccine'];
    temperature = json['temperature'];
    status = json['status'];
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    session = json['session'];
    invoiceRunningnumber = json['invoice_runningnumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employeeid'] = this.employeeid;
    data['name'] = this.name;
    data['ic'] = this.ic;
    data['phone'] = this.phone;
    data['commissionrate'] = this.commissionrate;
    data['bankdetails1'] = this.bankdetails1;
    data['bankdetails2'] = this.bankdetails2;
    data['firstvaccine'] = this.firstvaccine;
    data['secondvaccine'] = this.secondvaccine;
    data['temperature'] = this.temperature;
    data['status'] = this.status;
    data['remark'] = this.remark;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['session'] = this.session;
    data['invoice_runningnumber'] = this.invoiceRunningnumber;
    return data;
  }
}

class Invoicepayment {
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

  Invoicepayment(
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
        this.deletedAt});

  Invoicepayment.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceId = json['invoice_id'];
    type = json['type'];
    chequeno = json['chequeno'];
    customerId = json['customer_id'];
    amount = double.tryParse(json['amount'].toString());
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
    return data;
  }
}
