import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/extension/utility_extension.dart';

class PostDashboardEntity extends ApiDictReturnedExecutor<PostDashboardRequest, PostDashboardResponse> {
  @override
  PostDashboardResponse decodeResult(Map<String, dynamic> json) {
    return PostDashboardResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/dashboard";

  @override
  Future<Map<String, dynamic>> run(PostDashboardRequest request) async {
    Map<String, dynamic> response =await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "date": utils.dateTime.format(format: "yyyy-MM-dd", dateTime: request.date),
      },
    );
    String json = jsonEncode(response);
    return response;
  }

  @override
  bool get isIgnoreStatus => true;
}

class PostDashboardRequest {
  final DateTime date;

  PostDashboardRequest({required this.date});
}

class PostDashboardResponse {
  num? sales;
  num? cash;
  num? cashLeft;
  num? bankIn;
  num? publicBank;
  num? hongLeong;
  List<Wastage>? wastage;
  num? credit;
  num? onlinebank;
  num? tng;
  num? cheque;
  num? returnsAmount;
  num? offset;
  num? paid;
  num? productSoldIce;
  num? productSoldDetergent;
  Productsold? productsold;
  Productfoc? productfoc;
  List<Trip>? trip;
  List<Details>? tong;

  PostDashboardResponse({this.sales, this.cash, this.cashLeft, this.bankIn, this.publicBank, this.hongLeong, this.wastage, this.credit, this.onlinebank, this.tng, this.cheque, this.returnsAmount, this.offset, this.paid, this.productsold, this.productfoc, this.trip, this.productSoldIce, this.productSoldDetergent});

  static num? _parseNum(dynamic value) {
    if (value == null) return null;
    if (value is num) return value;
    if (value is String) {
      final cleaned = value.replaceAll(",", "");
      return num.tryParse(cleaned);
    }
    return null;
  }

  PostDashboardResponse.fromJson(Map<String, dynamic> json) {
    sales = _parseNum(json['sales']);
    cash = _parseNum(json['cash']);
    cashLeft = _parseNum(json['cash_left'] ?? json['offset'] ?? json['cashleft']);
    bankIn = _parseNum(json['bank_in'] ?? json['bankin']);
    publicBank = _parseNum(json['public_bank']);
    hongLeong = _parseNum(json['hong_leong']);
    productSoldIce = _parseNum(json['productsold_ice'] ?? json['product_sold_ice']);
    productSoldDetergent = _parseNum(json['productsold_detergent'] ?? json['product_sold_detergent']);
    if (json['wastage'] != null) {
      wastage = <Wastage>[];
      json['wastage'].forEach((v) {
        wastage!.add(new Wastage.fromJson(v));
      });
    }
    if (json['tong'] != null) {
      tong = <Details>[];
      json['tong'].forEach((v) {
        tong!.add(new Details.fromJson(v));
      });
    }
    credit = _parseNum(json['credit']);
    returnsAmount = _parseNum(json['returns']);
    offset = _parseNum(json['offset']);
    paid = _parseNum(json['paid']);
    onlinebank = _parseNum(json['onlinebank'] ?? json['paid']);
    tng = _parseNum(json['tng']);
    cheque = _parseNum(json['cheque']);
    productsold = json['productsold'] != null ? new Productsold.fromJson(json['productsold']) : null;
    productfoc = json['productfoc'] != null ? new Productfoc.fromJson(json['productfoc']) : null;
    if (json['trip'] != null) {
      trip = <Trip>[];
      json['trip'].forEach((v) {
        trip!.add(new Trip.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sales'] = this.sales;
    data['cash'] = this.cash;
    data['cash_left'] = this.cashLeft;
    data['bank_in'] = this.bankIn;
    data['public_bank'] = this.publicBank;
    data['hong_leong'] = this.hongLeong;
    data['product_sold_ice'] = this.productSoldIce;
    data['product_sold_detergent'] = this.productSoldDetergent;
    if (this.wastage != null) {
      data['wastage'] = this.wastage!.map((v) => v.toJson()).toList();
    }
    data['credit'] = this.credit;
    data['onlinebank'] = this.onlinebank;
    data['tng'] = this.tng;
    data['cheque'] = this.cheque;
    if (this.productsold != null) {
      data['productsold'] = this.productsold!.toJson();
    }
    if (this.productfoc != null) {
      data['productfoc'] = this.productfoc!.toJson();
    }
    if (this.trip != null) {
      data['trip'] = this.trip!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Wastage {
  String? name;
  num? quantity;

  Wastage({this.name, this.quantity});

  Wastage.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    quantity = PostDashboardResponse._parseNum(json['quantity']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['quantity'] = this.quantity;
    return data;
  }
}

class Productsold {
  num? totalQuantity;
  List<Details>? details;

  Productsold({this.totalQuantity, this.details});

  Productsold.fromJson(Map<String, dynamic> json) {
    totalQuantity = PostDashboardResponse._parseNum(json['total_quantity']);
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(new Details.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_quantity'] = this.totalQuantity;
    if (this.details != null) {
      data['details'] = this.details!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Details {
  String? name;
  num? quantity;
  num? price;

  Details({this.name, this.quantity, this.price});

  Details.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    quantity = PostDashboardResponse._parseNum(json['quantity']);
    price = PostDashboardResponse._parseNum(json['price']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['quantity'] = this.quantity;
    data['price'] = this.price;
    return data;
  }
}

class Productfoc {
  num? totalQuantity;

  // List<Null>? details;

  Productfoc({
    this.totalQuantity,
    // this.details,
  });

  Productfoc.fromJson(Map<String, dynamic> json) {
    totalQuantity = json['total_quantity'];
    // if (json['details'] != null) {
    //   details = <Null>[];
    //   json['details'].forEach((v) {
    //     details!.add(new Null.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_quantity'] = this.totalQuantity;
    // if (this.details != null) {
    //   data['details'] = this.details!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class Trip {
  num? id;
  String? driverName;
  String? kelindanName;
  String? lorryno;
  String? teamName;
  num? advanceAmount;

  Trip({this.id, this.driverName, this.kelindanName, this.lorryno, this.teamName, this.advanceAmount});

  Trip.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    driverName = json['driver_name'];
    kelindanName = json['kelindan_name'];
    lorryno = json['lorryno'];
    teamName = json['team_name'];
    advanceAmount = json['advance_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['driver_name'] = this.driverName;
    data['kelindan_name'] = this.kelindanName;
    data['lorryno'] = this.lorryno;
    data['team_name'] = this.teamName;
    data['advance_amount'] = this.advanceAmount;
    return data;
  }
}
