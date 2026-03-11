import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/entity/get_task_entity.dart';
import 'package:ice/extension/utility_extension.dart';

class GetPaginateTaskEntity extends ApiDictReturnedExecutor<GetPaginateTaskRequest, GetPaginateTaskResponse> {
  @override
  GetPaginateTaskResponse decodeResult(Map<String, dynamic> json) {
    return GetPaginateTaskResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/taskpage";

  @override
  Future<Map<String, dynamic>> run(GetPaginateTaskRequest request) async {
    Map<String, dynamic> response = await utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      queryParameters: {
        "size": request.size,
        "page": request.page,
      },
    );
    String json = jsonEncode(response["data"]);
    return response;
  }
}

class GetPaginateTaskRequest {
  final int page;
  final int size;

  GetPaginateTaskRequest({required this.page, required this.size});
}

class GetPaginateTaskResponse {
  Task? task;
  List<Stock>? stock;

  GetPaginateTaskResponse({this.task, this.stock});

  GetPaginateTaskResponse.fromJson(Map<String, dynamic> json) {
    task = json['task'] != null ? new Task.fromJson(json['task']) : null;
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
      data['task'] = this.task!.toJson();
    }
    if (this.stock != null) {
      data['stock'] = this.stock!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Task {
  num? currentPage;
  List<Data>? data;
  String? firstPageUrl;
  num? from;
  num? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  String? perPage;
  String? prevPageUrl;
  num? to;
  num? total;

  Task({this.currentPage, this.data, this.firstPageUrl, this.from, this.lastPage, this.lastPageUrl, this.links, this.nextPageUrl, this.path, this.perPage, this.prevPageUrl, this.to, this.total});

  Task.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(new Links.fromJson(v));
      });
    }
    nextPageUrl = json['next_page_url'];
    path = json['path'];
    perPage = json['per_page'];
    prevPageUrl = json['prev_page_url'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['current_page'] = this.currentPage;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['first_page_url'] = this.firstPageUrl;
    data['from'] = this.from;
    data['last_page'] = this.lastPage;
    data['last_page_url'] = this.lastPageUrl;
    if (this.links != null) {
      data['links'] = this.links!.map((v) => v.toJson()).toList();
    }
    data['next_page_url'] = this.nextPageUrl;
    data['path'] = this.path;
    data['per_page'] = this.perPage;
    data['prev_page_url'] = this.prevPageUrl;
    data['to'] = this.to;
    data['total'] = this.total;
    return data;
  }
}

class Data {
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

  Data({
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
  });

  Data.fromJson(Map<String, dynamic> json) {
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
  num? credit;
  List<StockProduct>? product;
  List<SpecialOffers>? specialOffers;
  List<Activefoc>? activefoc;
  String? groupDescription;

  Customer({
    this.id,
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
    this.credit,
    this.product,
    this.specialOffers,
    this.activefoc,
    this.groupDescription,
  });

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
    credit = json['credit'];
    if (json['product'] != null) {
      product = <StockProduct>[];
      json['product'].forEach((v) {
        product!.add(new StockProduct.fromJson(v));
      });
    }
    if (json['activefoc'] != null) {
      activefoc = <Activefoc>[];
      json['activefoc'].forEach((v) {
        activefoc!.add(new Activefoc.fromJson(v));
      });
    }
    if (json['special_offers'] != null) {
      specialOffers = <SpecialOffers>[];
      json['special_offers'].forEach((v) {
        specialOffers!.add(new SpecialOffers.fromJson(v));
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
    data['credit'] = this.credit;
    if (this.product != null) {
      data['product'] = this.product!.map((v) => v.toJson()).toList();
    }
    if (this.activefoc != null) {
      data['activefoc'] = this.activefoc!.map((v) => v.toJson()).toList();
    }
    if (this.specialOffers != null) {
      data['special_offers'] = this.specialOffers!.map((v) => v.toJson()).toList();
    }
    data['GroupDescription'] = this.groupDescription;
    return data;
  }
}

class SpecialOffers {
  SpecialProduct? product;
  num? targetAmount;
  num? currentAmount;
  num? remainingAmount;
  String? startDate;
  String? endDate;
  bool? isActive;
  bool? isEligible;

  SpecialOffers({this.product, this.targetAmount, this.currentAmount, this.remainingAmount, this.startDate, this.endDate, this.isActive, this.isEligible});

  SpecialOffers.fromJson(Map<String, dynamic> json) {
    product = json['product'] != null ? new SpecialProduct.fromJson(json['product']) : null;
    targetAmount = json['target_amount'];
    currentAmount = json['current_amount'];
    remainingAmount = json['remaining_amount'];
    startDate = json['start_date'];
    endDate = json['end_date'];
    isActive = json['is_active'];
    isEligible = json['is_eligible'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    data['target_amount'] = this.targetAmount;
    data['current_amount'] = this.currentAmount;
    data['remaining_amount'] = this.remainingAmount;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    data['is_active'] = this.isActive;
    data['is_eligible'] = this.isEligible;
    return data;
  }
}

class Activefoc {
  num? id;
  num? productId;
  num? customerId;
  num? achievequantity;
  num? quantity;
  num? freeProductId;
  num? freeQuantity;
  String? startdate;
  String? enddate;
  num? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Activefoc(
      {this.id,
      this.productId,
      this.customerId,
      this.achievequantity,
      this.quantity,
      this.freeProductId,
      this.freeQuantity,
      this.startdate,
      this.enddate,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Activefoc.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productId = json['product_id'];
    customerId = json['customer_id'];
    achievequantity = json['achievequantity'];
    quantity = json['quantity'];
    freeProductId = json['free_product_id'];
    freeQuantity = json['free_quantity'];
    startdate = json['startdate'];
    enddate = json['enddate'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['product_id'] = this.productId;
    data['customer_id'] = this.customerId;
    data['achievequantity'] = this.achievequantity;
    data['quantity'] = this.quantity;
    data['free_product_id'] = this.freeProductId;
    data['free_quantity'] = this.freeQuantity;
    data['startdate'] = this.startdate;
    data['enddate'] = this.enddate;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}

class SpecialProduct {
  num? id;
  num? offerId;
  num? productId;
  String? specialPrice;
  String? createdAt;
  String? updatedAt;

  SpecialProduct({this.id, this.offerId, this.productId, this.specialPrice, this.createdAt, this.updatedAt});

  SpecialProduct.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    offerId = json['offer_id'];
    productId = json['product_id'];
    specialPrice = json['special_price'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['offer_id'] = this.offerId;
    data['product_id'] = this.productId;
    data['special_price'] = this.specialPrice;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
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

class Links {
  String? url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['label'] = this.label;
    data['active'] = this.active;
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
  Product? product;

  Stock({this.id, this.lorryId, this.productId, this.quantity, this.createdAt, this.updatedAt, this.deletedAt, this.product});

  Stock.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    lorryId = json['lorry_id'];
    productId = json['product_id'];
    quantity = json['quantity'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    product = json['product'] != null ? new Product.fromJson(json['product']) : null;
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
  num? moq;
  num? status;
  num? type;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  StockProduct({this.id, this.code, this.name, this.price, this.moq, this.status, this.type, this.createdAt, this.updatedAt, this.deletedAt});

  StockProduct.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    price = json['price'];
    moq = json['moq'];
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
    data['moq'] = this.moq;
    data['status'] = this.status;
    data['type'] = this.type;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}
