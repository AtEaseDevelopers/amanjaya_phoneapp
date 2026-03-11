import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostReturnPdfEntity extends ApiStringReturnedExecutor<PostReturnPdfRequest> {
  @override
  String get path => "api/v1/driver/return/pdf";

  @override
  Future<Map<String, dynamic>> run(PostReturnPdfRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "return_id": request.returnId,
      },
    );
  }
}

class PostReturnPdfRequest {
  final String returnId;

  PostReturnPdfRequest({required this.returnId});
}

class PostReturnPdfResponse {}
