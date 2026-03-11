import 'dart:convert';
import 'dart:io';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:dio/dio.dart';

class PostAddInvoiceEntity extends ApiDictReturnedExecutor<
    PostAddInvoiceRequest, PostAddInvoiceResponse> {
  @override
  String get path => "api/v1/driver/invoice";

  String _asMoney2dp(num value) => value.toDouble().toStringAsFixed(2);

  Map<String, dynamic> parseInvoiceDetails(List<FocInventory> inventories) {
    Map<String, dynamic> data = {};

    int index = 0;
    for (var e in inventories) {
      data.addAll({"invoicedetail[$index][product_id]": e.inventory.id});
      data.addAll({"invoicedetail[$index][quantity]": e.inventory.unit.amount});
      data.addAll({
        "invoicedetail[$index][price]":
            e.isFoc ? 0 : _asMoney2dp(e.inventory.price.amount)
      });
      data.addAll({"invoicedetail[$index][foc]": e.isFoc ? 1 : 0});
      index++;
    }

    return data;
  }

  @override
  Future<Map<String, dynamic>> run(PostAddInvoiceRequest request) async {
    Map<String, dynamic> data = {
      "remark": request.remark,
      "customer_id": request.customerId,
      "date": utils.dateTime
          .format(format: "yyyy-MM-dd HH:mm:ss", dateTime: request.date),
      "invoice_id": request.invoiceId,
      "invoiceno": request.invoiceNo,
      "type": request.paymentMethod.typeId,
      "cheque_no": request.chequeNo,
      "discount_amt": request.discountAmt.amount,
      "total_price": request.totalPrice.amount,
      "offset_amount": _asMoney2dp(request.offsetAmount.amount),
      "paid_amount": request.paidAmount.amount,
      "invoicedetail": request.inventories.map((e) {
        return {
          "product_id": e.inventory.id,
          "quantity": e.inventory.unit.amount,
          "price": e.isFoc ? 0 : _asMoney2dp(e.inventory.price.amount),
          "foc": e.isFoc,
        };
      }).toList(),
    };

    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: data,
    );

    String json = jsonEncode(response);
    return response;
  }

  @override
  PostAddInvoiceResponse decodeResult(Map<String, dynamic> json) {
    return PostAddInvoiceResponse.fromJson(json);
  }
}

class PostAddInvoiceRequest {
  final DateTime date;
  final String customerId;
  final String remark;
  final String invoiceId;
  final String invoiceNo;
  final String chequeNo;
  final Decimal totalPrice;
  final Decimal discountAmt;
  final Decimal offsetAmount;
  final Decimal paidAmount;
  final PaymentMethod paymentMethod;
  final List<FocInventory> inventories;
  final File? receipt;

  PostAddInvoiceRequest({
    required this.date,
    required this.customerId,
    required this.remark,
    required this.invoiceId,
    required this.invoiceNo,
    required this.chequeNo,
    required this.totalPrice,
    required this.discountAmt,
    required this.offsetAmount,
    required this.paidAmount,
    required this.paymentMethod,
    required this.inventories,
    required this.receipt,
  });
}

class PostAddInvoiceResponse {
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
  String? discountAmount;
  num? newcredit;
  List<Invoicedetail>? invoicedetail;

  PostAddInvoiceResponse(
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
      this.discountAmount,
      this.newcredit,
      this.invoicedetail});

  PostAddInvoiceResponse.fromJson(Map<String, dynamic> json) {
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
    discountAmount = json['discount_amount'];
    newcredit = json['newcredit'];
    if (json['invoicedetail'] != null) {
      invoicedetail = <Invoicedetail>[];
      json['invoicedetail'].forEach((v) {
        invoicedetail!.add(new Invoicedetail.fromJson(v));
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
    data['discount_amount'] = this.discountAmount;
    data['newcredit'] = this.newcredit;
    if (this.invoicedetail != null) {
      data['invoicedetail'] =
          this.invoicedetail!.map((v) => v.toJson()).toList();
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
  num? isFoc;
  num? discountPercentage;
  num? discountAmount;
  num? priceAfterDiscount;
  num? driverId;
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
      this.isFoc,
      this.discountPercentage,
      this.discountAmount,
      this.priceAfterDiscount,
      this.driverId,
      this.product});

  Invoicedetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceId = json['invoice_id'];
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
    driverId = json['driver_id'];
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
    data['is_foc'] = this.isFoc;
    data['discount_percentage'] = this.discountPercentage;
    data['discount_amount'] = this.discountAmount;
    data['price_after_discount'] = this.priceAfterDiscount;
    data['driver_id'] = this.driverId;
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
