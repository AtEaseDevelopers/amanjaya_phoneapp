import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostUpdateLocationEntity extends ApiEmptyReturnedExecutor<PostUpdateLocationRequest> {
  @override
  String get path => "api/v1/driver/location";

  @override
  Future<Map<String, dynamic>> run(request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      headers: await headers,
      path: path,
      data: {
        "date": utils.dateTime.format(format: "yyyy-MM-dd HH:mm:ss", dateTime: request.dateTime),
        "latitude": request.latitude,
        "longitude": request.longitude,
      },
    );
  }
}

class PostUpdateLocationRequest {
  final DateTime dateTime;
  final String latitude;
  final String longitude;

  PostUpdateLocationRequest({required this.dateTime, required this.latitude, required this.longitude});
}
