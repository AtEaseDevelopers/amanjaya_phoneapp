import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/extension/utility_extension.dart';

class PostLogoutEntity extends ApiEmptyReturnedExecutor {
  @override
  String get path => "api/v1/driver/logout";

  @override
  Future<Map<String, dynamic>> run(request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      headers: await headers,
      path: path,
      data: {
        "session": await services.authenticate.getUserToken(),
      },
    );
  }
}
