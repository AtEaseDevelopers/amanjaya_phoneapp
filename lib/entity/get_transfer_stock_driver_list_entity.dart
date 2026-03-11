import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetTransferStockDriverListEntity extends ApiListReturnedExecutor<void, List<GetTransferStockDriverListResponse>> {
  @override
  List<GetTransferStockDriverListResponse> decodeResult(List json) {
    return List.from(json).map((e) => GetTransferStockDriverListResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/stock/listdriver";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }
}

class GetTransferStockDriverListResponse {
  num? driverId;
  String? name;
  String? employeeid;

  GetTransferStockDriverListResponse({this.driverId, this.name, this.employeeid});

  GetTransferStockDriverListResponse.fromJson(Map<String, dynamic> json) {
    driverId = json['driver_id'];
    name = json['name'];
    employeeid = json['employeeid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['driver_id'] = this.driverId;
    data['name'] = this.name;
    data['employeeid'] = this.employeeid;
    return data;
  }
}
