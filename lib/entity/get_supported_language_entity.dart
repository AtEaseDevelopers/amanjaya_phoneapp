import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetSupportedLanguageEntity extends ApiListReturnedExecutor<void, List<GetSupportedLanguageResponse>> {
  @override
  String get path => "api/v1/supported-languages";

  @override
  Future<Map<String, dynamic>> run(request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }

  @override
  List<GetSupportedLanguageResponse> decodeResult(List json) {
    return List.from(json).map((e) => GetSupportedLanguageResponse.fromJson(e)).toList();
  }
}

class GetSupportedLanguageResponse {
  String? language;
  String? code;
  int? version;

  GetSupportedLanguageResponse({this.language, this.code, this.version});

  GetSupportedLanguageResponse.fromJson(Map<String, dynamic> json) {
    language = json['language'];
    code = json['code'];
    version = json['version'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['language'] = this.language;
    data['code'] = this.code;
    data['version'] = this.version;
    return data;
  }
}
