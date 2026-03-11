import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetLorryListEntity extends ApiListReturnedExecutor<void, List<GetLorryListResponse>> {
  @override
  List<GetLorryListResponse> decodeResult(List json) {
    return List.from(json).map((e) => GetLorryListResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/lorry";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }
}

class GetLorryListResponse {
  num? id;
  String? name;

  GetLorryListResponse({this.id, this.name});

  GetLorryListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['lorryno'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['lorryno'] = this.name;
    return data;
  }
}
