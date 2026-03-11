import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostAddCustomerPaymentEntity extends ApiEmptyReturnedExecutor<PostAddCustomerPaymentRequest> {
  @override
  String get path => "api/v1/driver/customer/makepayment";

  @override
  Future<Map<String, dynamic>> run(PostAddCustomerPaymentRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "customer_id": request.customerId,
        "amount": request.amount.amount,
      },
    );
  }
}

class PostAddCustomerPaymentRequest {
  final String customerId;
  final Decimal amount;

  PostAddCustomerPaymentRequest({required this.customerId, required this.amount});
}
