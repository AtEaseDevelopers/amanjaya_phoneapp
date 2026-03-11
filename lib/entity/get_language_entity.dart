import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetLanguageEntity extends ApiDictReturnedExecutor<GetLanguageRequest, Map<String, dynamic>> {
  @override
  Map<String, dynamic> decodeResult(Map<String, dynamic> json) {
    return json;
  }

  @override
  String get path => "api/v1/language";

  @override
  Future<Map<String, dynamic>> run(GetLanguageRequest request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "code": request.code,
      },
    );

    String json = jsonEncode(response);

    return response;
  }
}

class GetLanguageRequest {
  final String code;

  GetLanguageRequest({required this.code});
}

class GetLanguageResponse {}
