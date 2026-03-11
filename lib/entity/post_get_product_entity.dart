import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostGetProductEntity extends ApiListReturnedExecutor<PostGetProductRequest, List<PostGetProductResponse>> {
  @override
  List<PostGetProductResponse> decodeResult(List json) {
    return List.from(json).map((e) => PostGetProductResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/product";

  @override
  Future<Map<String, dynamic>> run(PostGetProductRequest request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "customer_id": request.customerId,
      },
    );

    String json = jsonEncode(response);

    return response;

  }
}

class PostGetProductRequest {
  final String customerId;

  PostGetProductRequest({required this.customerId});
}

class PostGetProductResponse {
  num? id;
  String? code;
  String? name;
  num? price;
  num? moq;
  num? type;

  PostGetProductResponse({this.id, this.code, this.name, this.price, this.moq});

  PostGetProductResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    name = json['name'];
    price = json['price'];
    moq = json['moq'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['name'] = this.name;
    data['price'] = this.price;
    data['moq'] = this.moq;
    data['type'] = this.type;
    return data;
  }
}
