import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetStockListEntity extends ApiListReturnedExecutor<void, List<GetStockListResponse>> {
  @override
  List<GetStockListResponse> decodeResult(List json) {
    return List.from(json).map((e) => GetStockListResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/stock";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }
}

class GetStockListResponse {
  num? id;
  num? quantity;
  num? productId;
  String? name;
  num? type;
  num? price;

  GetStockListResponse({this.id, this.quantity, this.productId, this.name, this.price});

  GetStockListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    quantity = json['quantity'];
    productId = json['product_id'];
    name = json['name'];
    type = json['type'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['quantity'] = this.quantity;
    data['product_id'] = this.productId;
    data['name'] = this.name;
    data['type'] = this.type;
    data['price'] = this.price;
    return data;
  }
}
