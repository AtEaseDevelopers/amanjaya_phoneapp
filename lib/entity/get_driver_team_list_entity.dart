import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetDriverTeamListEntity extends ApiListReturnedExecutor<void, List<GetDriverTeamListResponse>> {
  @override
  List<GetDriverTeamListResponse> decodeResult(List json) {
    return List.from(json).map((e) => GetDriverTeamListResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/teams";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }
}

class GetDriverTeamListResponse {
  num? id;
  String? name;

  GetDriverTeamListResponse({this.id, this.name});

  GetDriverTeamListResponse.fromJson(Map<String, dynamic> json) {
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
