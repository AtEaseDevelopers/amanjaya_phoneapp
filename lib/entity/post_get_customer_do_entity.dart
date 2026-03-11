
import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostGetCustomerDoEntity extends ApiDictReturnedExecutor<PostGetCustomerDoRequest, PostGetCustomerDoResponse> {
  @override
  PostGetCustomerDoResponse decodeResult(Map<String, dynamic> json) {
    return PostGetCustomerDoResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/customer/do";

  @override
  Future<Map<String, dynamic>> run(PostGetCustomerDoRequest request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "customer_id": request.customerId,
        "do_id": request.doId,
      },
    );

    String json = jsonEncode(response);
    return response;
  }
}

class PostGetCustomerDoRequest {
  final String customerId;
  final String doId;

  PostGetCustomerDoRequest({required this.customerId, required this.doId});
}



class PostGetCustomerDoResponse {
  num? id;
  String? doNo;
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
  num? isConverted;
  String? discountAmount;
  num? newcredit;
  List<Details>? details;
  Customer? customer;
  Driver? driver;
  int? totalQty;
  int? fulfilledQty;

  PostGetCustomerDoResponse(
      {this.id,
        this.doNo,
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
        this.isConverted,
        this.discountAmount,
        this.newcredit,
        this.details,
        this.customer,
        this.driver,
        this.totalQty,
        this.fulfilledQty});

  PostGetCustomerDoResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    doNo = json['do_no'];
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
    isConverted = json['is_converted'];
    discountAmount = json['discount_amount'];
    totalQty = json['total_qty'];
    fulfilledQty = json['fulfilled_qty'];
    newcredit = json['newcredit'];
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(new Details.fromJson(v));
      });
    }
    customer = json['customer'] != null
        ? new Customer.fromJson(json['customer'])
        : null;
    driver =
    json['driver'] != null ? new Driver.fromJson(json['driver']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['do_no'] = this.doNo;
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
    data['is_converted'] = this.isConverted;
    data['discount_amount'] = this.discountAmount;
    data['newcredit'] = this.newcredit;
    data['total_qty'] = this.totalQty;
    data['fulfilled_qty'] = this.fulfilledQty;
    if (this.details != null) {
      data['details'] = this.details!.map((v) => v.toJson()).toList();
    }
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    if (this.driver != null) {
      data['driver'] = this.driver!.toJson();
    }
    return data;
  }
}

class Details {
  num? id;
  num? doId;
  num? productId;
  num? quantity;
  num? price;
  num? totalprice;
  String? remark;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  num? isFoc;
  num? discountPercentage;
  num? discountAmount;
  num? priceAfterDiscount;
  Product? product;

  Details(
      {this.id,
        this.doId,
        this.productId,
        this.quantity,
        this.price,
        this.totalprice,
        this.remark,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.isFoc,
        this.discountPercentage,
        this.discountAmount,
        this.priceAfterDiscount,
        this.product});

  Details.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    doId = json['do_id'];
    productId = json['product_id'];
    quantity = json['quantity'];
    price = json['price'];
    totalprice = json['totalprice'];
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    isFoc = json['is_foc'];
    discountPercentage = json['discount_percentage'];
    discountAmount = json['discount_amount'];
    priceAfterDiscount = json['price_after_discount'];
    product =
    json['product'] != null ? new Product.fromJson(json['product']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['do_id'] = this.doId;
    data['product_id'] = this.productId;
    data['quantity'] = this.quantity;
    data['price'] = this.price;
    data['totalprice'] = this.totalprice;
    data['remark'] = this.remark;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['is_foc'] = this.isFoc;
    data['discount_percentage'] = this.discountPercentage;
    data['discount_amount'] = this.discountAmount;
    data['price_after_discount'] = this.priceAfterDiscount;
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
  String? birthdate;
  String? email;
  String? ic;
  String? oldic;
  String? phone;
  String? address1;
  String? address2;
  String? address3;
  String? address4;
  String? grouping;
  String? caption;
  String? carplate;
  num? lorryId;
  String? bankdetails1;
  String? bankdetails2;
  String? firstvaccine;
  String? secondvaccine;
  num? temperature;
  num? status;
  String? remark;
  String? sTRUDF1;
  String? sTRUDF2;
  String? sTRUDF3;
  String? iNTUDF1;
  String? iNTUDF2;
  String? iNTUDF3;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? session;
  String? invoiceRunningnumber;

  Driver(
      {this.id,
        this.employeeid,
        this.name,
        this.birthdate,
        this.email,
        this.ic,
        this.oldic,
        this.phone,
        this.address1,
        this.address2,
        this.address3,
        this.address4,
        this.grouping,
        this.caption,
        this.carplate,
        this.lorryId,
        this.bankdetails1,
        this.bankdetails2,
        this.firstvaccine,
        this.secondvaccine,
        this.temperature,
        this.status,
        this.remark,
        this.sTRUDF1,
        this.sTRUDF2,
        this.sTRUDF3,
        this.iNTUDF1,
        this.iNTUDF2,
        this.iNTUDF3,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.session,
        this.invoiceRunningnumber});

  Driver.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeid = json['employeeid'];
    name = json['name'];
    birthdate = json['birthdate'];
    email = json['email'];
    ic = json['ic'];
    oldic = json['oldic'];
    phone = json['phone'];
    address1 = json['address1'];
    address2 = json['address2'];
    address3 = json['address3'];
    address4 = json['address4'];
    grouping = json['grouping'];
    caption = json['caption'];
    carplate = json['carplate'];
    lorryId = json['lorry_id'];
    bankdetails1 = json['bankdetails1'];
    bankdetails2 = json['bankdetails2'];
    firstvaccine = json['firstvaccine'];
    secondvaccine = json['secondvaccine'];
    temperature = json['temperature'];
    status = json['status'];
    remark = json['remark'];
    sTRUDF1 = json['STR_UDF1'];
    sTRUDF2 = json['STR_UDF2'];
    sTRUDF3 = json['STR_UDF3'];
    iNTUDF1 = json['INT_UDF1'];
    iNTUDF2 = json['INT_UDF2'];
    iNTUDF3 = json['INT_UDF3'];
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
    data['birthdate'] = this.birthdate;
    data['email'] = this.email;
    data['ic'] = this.ic;
    data['oldic'] = this.oldic;
    data['phone'] = this.phone;
    data['address1'] = this.address1;
    data['address2'] = this.address2;
    data['address3'] = this.address3;
    data['address4'] = this.address4;
    data['grouping'] = this.grouping;
    data['caption'] = this.caption;
    data['carplate'] = this.carplate;
    data['lorry_id'] = this.lorryId;
    data['bankdetails1'] = this.bankdetails1;
    data['bankdetails2'] = this.bankdetails2;
    data['firstvaccine'] = this.firstvaccine;
    data['secondvaccine'] = this.secondvaccine;
    data['temperature'] = this.temperature;
    data['status'] = this.status;
    data['remark'] = this.remark;
    data['STR_UDF1'] = this.sTRUDF1;
    data['STR_UDF2'] = this.sTRUDF2;
    data['STR_UDF3'] = this.sTRUDF3;
    data['INT_UDF1'] = this.iNTUDF1;
    data['INT_UDF2'] = this.iNTUDF2;
    data['INT_UDF3'] = this.iNTUDF3;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['session'] = this.session;
    data['invoice_runningnumber'] = this.invoiceRunningnumber;
    return data;
  }
}
