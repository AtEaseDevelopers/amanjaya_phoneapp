import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetKelindanListEntity extends ApiListReturnedExecutor<void, List<GetKelindanListResponse>> {
  @override
  List<GetKelindanListResponse> decodeResult(List json) {
    return List.from(json).map((e) => GetKelindanListResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/kelindan";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }
}

class GetKelindanListResponse {
  num? id;
  String? name;

  GetKelindanListResponse({this.id, this.name});

  GetKelindanListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
