import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostStartTaskEntity extends ApiEmptyReturnedExecutor<PostStartTaskRequest> {
  @override
  String get path => "api/v1/driver/task/start";

  @override
  Future<Map<String, dynamic>> run(PostStartTaskRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      headers: await headers,
      path: path,
      data: {
        "task_id": request.tripId,
      },
    );
  }
}

class PostStartTaskRequest {
  final String tripId;

  PostStartTaskRequest({required this.tripId});
}
