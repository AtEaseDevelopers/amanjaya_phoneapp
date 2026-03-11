import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/extension/utility_extension.dart';

class PostAddDoEntity extends ApiDictReturnedExecutor<PostAddDoRequest, PostAddDoResponse> {
  @override
  String get path => "api/v1/driver/do";

  @override
  Future<Map<String, dynamic>> run(request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "remark": request.remark,
        "customer_id": request.customerId,
        "date": utils.dateTime.format(format: "yyyy-MM-dd HH:mm:ss", dateTime: request.date),
        "total_price": request.totalPrice.amount,
        "discount_amt": request.discountAmt.amount,
        if (request.partialQty != null) "partial_qty": request.partialQty,
        "dodetail": request.inventories.map(
          (e) {
            return {
              "product_id": e.inventory.id,
              "quantity": e.inventory.unit.amount,
              "price": e.isFoc ? 0 : e.inventory.price.amount,
              "foc": e.isFoc,
            };
          },
        ).toList(),
      },
    );

    String json = jsonEncode(response);

    return response;
  }

  @override
  PostAddDoResponse decodeResult(Map<String, dynamic> json) {
    return PostAddDoResponse.fromJson(json);
  }
}

class PostAddDoRequest {
  final DateTime date;
  final String customerId;
  final String remark;
  final Decimal totalPrice;
  final Decimal discountAmt;
  final List<FocInventory> inventories;
  final int? partialQty;

  PostAddDoRequest({
    required this.date,
    required this.customerId,
    required this.remark,
    required this.totalPrice,
    required this.discountAmt,
    required this.inventories,
    this.partialQty,
  });
}

class PostAddDoResponse {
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
  String? remark;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  num? isConverted;
  String? discountAmount;
  num? newcredit;
  List<Details>? details;

  PostAddDoResponse(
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
        this.remark,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.isConverted,
        this.discountAmount,
        this.newcredit,
        this.details});

  PostAddDoResponse.fromJson(Map<String, dynamic> json) {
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
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    isConverted = json['is_converted'];
    discountAmount = json['discount_amount'];
    newcredit = json['newcredit'];
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(new Details.fromJson(v));
      });
    }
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
    data['remark'] = this.remark;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['is_converted'] = this.isConverted;
    data['discount_amount'] = this.discountAmount;
    data['newcredit'] = this.newcredit;
    if (this.details != null) {
      data['details'] = this.details!.map((v) => v.toJson()).toList();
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

