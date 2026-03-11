import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostStockTransactionEntity extends ApiListReturnedExecutor<PostStockTransactionRequest, List<PostStockTransactionResponse>> {
  @override
  List<PostStockTransactionResponse> decodeResult(List json) {
    return List.from(json).map((e) => PostStockTransactionResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/stock/transaction";

  @override
  Future<Map<String, dynamic>> run(PostStockTransactionRequest request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      headers: await headers,
      path: path,
      data: {
        "date": utils.dateTime.format(format: "yyyy-MM-dd", dateTime: request.dateTime),
      },
    );
    return response;
  }
}

class PostStockTransactionRequest {
  final DateTime dateTime;

  PostStockTransactionRequest({required this.dateTime});
}

class PostStockTransactionResponse {
  num? id;
  num? quantity;
  num? type;
  String? date;
  String? name;

  PostStockTransactionResponse({this.id, this.quantity, this.type, this.date, this.name});

  PostStockTransactionResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    quantity = json['quantity'];
    type = json['type'];
    date = json['date'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['quantity'] = this.quantity;
    data['type'] = this.type;
    data['date'] = this.date;
    data['name'] = this.name;
    return data;
  }
}
