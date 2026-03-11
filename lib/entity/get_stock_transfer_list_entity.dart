import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetStockTransferListEntity extends ApiDictReturnedExecutor<void, GetStockTransferListResponse> {
  @override
  GetStockTransferListResponse decodeResult(Map<String, dynamic> json) {
    return GetStockTransferListResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/stock/transfer";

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
class GetStockTransferListResponse {
  List<Request>? request;
  List<Pending>? pending;

  GetStockTransferListResponse({this.request});

  GetStockTransferListResponse.fromJson(Map<String, dynamic> json) {
    if (json['request'] != null) {
      request = <Request>[];
      json['request'].forEach((v) {
        request!.add(new Request.fromJson(v));
      });
    }
    if (json['pending'] != null) {
      pending = <Pending>[];
      json['pending'].forEach((v) {
        pending!.add(new Pending.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.request != null) {
      data['request'] = this.request!.map((v) => v.toJson()).toList();
    }
    // if (this.pending != null) {
    //   data['pending'] = this.pending!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class Request {
  num? id;
  String? date;
  num? status;
  num? quantity;
  num? productId;
  num? toDriverId;
  Product? product;
  Product? todriver;

  Request(
      {this.id,
        this.date,
        this.status,
        this.quantity,
        this.productId,
        this.toDriverId,
        this.product,
        this.todriver});

  Request.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    status = json['status'];
    quantity = json['quantity'];
    productId = json['product_id'];
    toDriverId = json['to_driver_id'];
    product =
    json['product'] != null ? new Product.fromJson(json['product']) : null;
    todriver = json['todriver'] != null
        ? new Product.fromJson(json['todriver'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['date'] = this.date;
    data['status'] = this.status;
    data['quantity'] = this.quantity;
    data['product_id'] = this.productId;
    data['to_driver_id'] = this.toDriverId;
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    if (this.todriver != null) {
      data['todriver'] = this.todriver!.toJson();
    }
    return data;
  }
}

class Product {
  num? id;
  String? name;

  Product({this.id, this.name});

  Product.fromJson(Map<String, dynamic> json) {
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

class Pending {
  num? id;
  String? date;
  num? status;
  num? quantity;
  num? productId;
  num? fromDriverId;
  Product? product;
  Product? fromdriver;

  Pending(
      {this.id,
        this.date,
        this.status,
        this.quantity,
        this.productId,
        this.fromDriverId,
        this.product,
        this.fromdriver});

  Pending.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    status = json['status'];
    quantity = json['quantity'];
    productId = json['product_id'];
    fromDriverId = json['from_driver_id'];
    product =
    json['product'] != null ? new Product.fromJson(json['product']) : null;
    fromdriver = json['fromdriver'] != null
        ? new Product.fromJson(json['fromdriver'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['date'] = this.date;
    data['status'] = this.status;
    data['quantity'] = this.quantity;
    data['product_id'] = this.productId;
    data['from_driver_id'] = this.fromDriverId;
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    if (this.fromdriver != null) {
      data['fromdriver'] = this.fromdriver!.toJson();
    }
    return data;
  }
}


