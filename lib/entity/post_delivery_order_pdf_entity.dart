import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostDeliveryOrderPdfEntity extends ApiStringReturnedExecutor<PostDeliveryOrderPdfRequest> {
  @override
  String get path => "api/v1/driver/do/pdf";

  @override
  Future<Map<String, dynamic>> run(PostDeliveryOrderPdfRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "do_id": request.doId,
      },
    );
  }
}

class PostDeliveryOrderPdfRequest {
  final String doId;

  PostDeliveryOrderPdfRequest({required this.doId});
}

class PostDeliveryOrderPdfResponse {}
