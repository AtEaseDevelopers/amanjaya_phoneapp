import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/utils/interface/http.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetCustomerListEntity extends ApiListReturnedExecutor<void, List<GetCustomerListResponse>> {
  @override
  List<GetCustomerListResponse> decodeResult(List json) {
    print(json);
    return List.from(json).map((e) => GetCustomerListResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/customer";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      timeout: HttpTimeout(
        send: const Duration(seconds: 30),
        connect: const Duration(seconds: 30),
        receive: const Duration(seconds: 30),
      ),
    );
  }
}

class GetCustomerListResponse {
  num? id;
  String? code;
  String? company;
  String? chineseName;
  num? paymentterm;
  String? group;
  num? agentId;
  num? supervisorId;
  String? phone;
  String? address;
  num? status;
  String? tin;
  String? sst;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  num? credit;

  GetCustomerListResponse({this.id, this.code, this.company, this.chineseName, this.paymentterm, this.group, this.agentId, this.supervisorId, this.phone, this.address, this.status, this.tin, this.sst, this.createdAt, this.updatedAt, this.deletedAt, this.credit});

  GetCustomerListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    company = json['company'];
    chineseName = json['chinese_name'];
    paymentterm = json['paymentterm'];
    group = json['group'];
    agentId = json['agent_id'];
    supervisorId = json['supervisor_id'];
    phone = json['phone'];
    address = json['address'];
    status = json['status'];
    tin = json['tin'];
    sst = json['sst'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    credit = json['credit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['company'] = this.company;
    data['chinese_name'] = this.chineseName;
    data['paymentterm'] = this.paymentterm;
    data['group'] = this.group;
    data['agent_id'] = this.agentId;
    data['supervisor_id'] = this.supervisorId;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['status'] = this.status;
    data['tin'] = this.tin;
    data['sst'] = this.sst;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['credit'] = this.credit;
    return data;
  }
}
