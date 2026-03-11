import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetTranslationByCodeEntity extends ApiDictReturnedExecutor<GetTranslationByCodeRequest, GetTranslationByCodeResponse> {
  @override
  GetTranslationByCodeResponse decodeResult(Map<String, dynamic> json) {
    return GetTranslationByCodeResponse();
  }

  @override
  String get path => "api/v1/language";

  @override
  Future<Map<String, dynamic>> run(GetTranslationByCodeRequest request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }
}

class GetTranslationByCodeRequest {}

class GetTranslationByCodeResponse {}
