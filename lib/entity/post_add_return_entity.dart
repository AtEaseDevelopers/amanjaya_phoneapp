import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/extension/utility_extension.dart';

class PostAddReturnEntity extends ApiDictReturnedExecutor<PostAddReturnRequest, PostAddReturnResponse> {
  @override
  PostAddReturnResponse decodeResult(Map<String, dynamic> json) {
    return PostAddReturnResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/return";

  @override
  Future<Map<String, dynamic>> run(PostAddReturnRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "date": utils.dateTime.format(format: "yyyy-MM-dd HH:mm:ss", dateTime: request.date),
        "customer_id": request.customerId,
        "type": request.paymentMethod.typeId,
        "remark": request.remark,
        "return_id": request.returnId,
        "returnno": request.returnNo,
        "returndetail": request.details
            .map(
              (e) => {
                "product_id": e.productId,
                "quantity": e.quantity,
                "price": e.price.amount,
              },
            )
            .toList(),
      },
    );
  }
}

class PostAddReturnRequest {
  final DateTime date;
  final String customerId;
  final PaymentMethod paymentMethod;
  final String remark;
  final String? returnId;
  final String? returnNo;
  final List<ReturnDetail> details;

  PostAddReturnRequest({
    required this.date,
    required this.customerId,
    required this.paymentMethod,
    required this.remark,
    required this.details,
    this.returnId,
    this.returnNo,
  });
}

class ReturnDetail {
  final String productId;
  final int quantity;
  final Decimal price;

  ReturnDetail({
    required this.productId,
    required this.quantity,
    required this.price,
  });
}

class PostAddReturnResponse {
  num? id;
  String? returnNo;

  PostAddReturnResponse({this.id, this.returnNo});

  PostAddReturnResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    returnNo = json['returnno'];
  }
}
