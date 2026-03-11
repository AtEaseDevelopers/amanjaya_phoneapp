import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostPushTaskEntity extends ApiEmptyReturnedExecutor<PostPushTaskRequest> {
  @override
  String get path => "api/v1/driver/task/push";

  @override
  Future<Map<String, dynamic>> run(PostPushTaskRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      headers: await headers,
      path: path,
      data: {
        "driver_id": request.driverId,
        "transferdetail": request.taskIdList.map((e) => {"task_id": e}).toList(),
      },
    );
  }
}

class PostPushTaskRequest {
  final String driverId;
  final List<String> taskIdList;

  PostPushTaskRequest({required this.driverId, required this.taskIdList});
}
