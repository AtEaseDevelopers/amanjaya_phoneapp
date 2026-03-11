import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostInvoicePdfEntity extends ApiStringReturnedExecutor<PostInvoicePdfRequest> {
  @override
  String get path => "api/v1/driver/invoice/pdf";

  @override
  Future<Map<String, dynamic>> run(PostInvoicePdfRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "invoice_id": request.invoiceId,
      },
    );
  }
}

class PostInvoicePdfRequest {
  final String invoiceId;

  PostInvoicePdfRequest({required this.invoiceId});
}

class PostInvoicePdfResponse {}
