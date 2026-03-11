import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetTaskEntity extends ApiDictReturnedExecutor<void, GetTaskResponse> {
  @override
  GetTaskResponse decodeResult(Map<String, dynamic> json) {
    return GetTaskResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/task";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    Map<String, dynamic> response = await utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
    String json = jsonEncode(response["data"]);
    return response;
  }
}

class GetTaskResponse {
  List<Task>? task;
  List<Stock>? stock;

  GetTaskResponse({this.task, this.stock});

  GetTaskResponse.fromJson(Map<String, dynamic> json) {
    if (json['task'] != null) {
      task = <Task>[];
      json['task'].forEach((v) {
        task!.add(new Task.fromJson(v));
      });
    }
    if (json['stock'] != null) {
      stock = <Stock>[];
      json['stock'].forEach((v) {
        stock!.add(new Stock.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.task != null) {
      data['task'] = this.task!.map((v) => v.toJson()).toList();
    }
    if (this.stock != null) {
      data['stock'] = this.stock!.map((v) => v.toJson()).toList();
    }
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


  Task({
    this.id,
    this.date,
    this.tripId,
    this.driverId,
    this.customerId,
    this.sequence,
    this.invoiceId,
    this.status,
    this.based,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.customer,
    // this.invoice,
  });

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
    // invoice = json['invoice'];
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
    // data['invoice'] = this.invoice;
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
  num? credit;
  List<StockProduct>? product;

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
      this.groupDescription,
      this.credit,
      this.product,});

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
    credit = json['credit'];
    if (json['product'] != null) {
      product = <StockProduct>[];
      json['product'].forEach((v) {
        product!.add(new StockProduct.fromJson(v));
      });
    }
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
    // if (this.activefoc != null) {
    //   data['activefoc'] = this.activefoc!.map((v) => v.toJson()).toList();
    // }
    data['credit'] = this.credit;
    if (this.product != null) {
      data['product'] = this.product!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Product {
  num? id;
  String? code;
  String? name;
  num? price;

  Product({this.id, this.code, this.name, this.price});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name'] = this.name;
    data['price'] = this.price;
    return data;
  }
}

class Stock {
  num? id;
  num? lorryId;
  num? productId;
  num? quantity;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  StockProduct? product;

  Stock({this.id, this.lorryId, this.productId, this.quantity, this.createdAt, this.updatedAt, this.deletedAt, this.product});

  Stock.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    lorryId = json['lorry_id'];
    productId = json['product_id'];
    quantity = json['quantity'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    product = json['product'] != null ? new StockProduct.fromJson(json['product']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['lorry_id'] = this.lorryId;
    data['product_id'] = this.productId;
    data['quantity'] = this.quantity;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    return data;
  }
}

class StockProduct {
  num? id;
  String? code;
  String? name;
  num? price;
  num? status;
  num? type;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  StockProduct({this.id, this.code, this.name, this.price, this.status, this.type, this.createdAt, this.updatedAt, this.deletedAt});

  StockProduct.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    price = double.tryParse(json['price'].toString());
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
