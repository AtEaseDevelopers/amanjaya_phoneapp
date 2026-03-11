import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostPaymentPdfEntity extends ApiStringReturnedExecutor<PostPaymentPdfRequest> {
  @override
  String get path => "api/v1/driver/invoicepayment/pdf";

  @override
  Future<Map<String, dynamic>> run(PostPaymentPdfRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "payment_id": request.paymentId,
      },
    );
  }
}

class PostPaymentPdfRequest {
  final String paymentId;

  PostPaymentPdfRequest({required this.paymentId});
}

class PostPaymentPdfResponse {}
