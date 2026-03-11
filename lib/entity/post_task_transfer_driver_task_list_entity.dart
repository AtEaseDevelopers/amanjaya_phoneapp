import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostTaskTransferDriverTaskListEntity extends ApiListReturnedExecutor<PostTaskTransferDriverTaskListRequest, List<PostTaskTransferDriverTaskListResponse>> {
  @override
  List<PostTaskTransferDriverTaskListResponse> decodeResult(List json) {
    return List.from(json).map((e) => PostTaskTransferDriverTaskListResponse()).toList();
  }

  @override
  String get path => "api/v1/driver/task/driver";

  @override
  Future<Map<String, dynamic>> run(PostTaskTransferDriverTaskListRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      headers: await headers,
      path: path,
      data: {
        "driver_id": request.driverId,
      },
    );
  }
}

class PostTaskTransferDriverTaskListRequest {
  final String driverId;

  PostTaskTransferDriverTaskListRequest({required this.driverId});
}

class PostTaskTransferDriverTaskListResponse {
  num? customerId;
  num? sequence;
  num? invoiceId;
  Customer? customer;

  PostTaskTransferDriverTaskListResponse({this.customerId, this.sequence, this.invoiceId, this.customer});

  PostTaskTransferDriverTaskListResponse.fromJson(Map<String, dynamic> json) {
    customerId = json['customer_id'];
    sequence = json['sequence'];
    invoiceId = json['invoice_id'];
    customer = json['customer'] != null ? new Customer.fromJson(json['customer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customer_id'] = this.customerId;
    data['sequence'] = this.sequence;
    data['invoice_id'] = this.invoiceId;
    if (this.customer != null) {
      data['customer'] = this.customer!.toJson();
    }
    return data;
  }
}

class Customer {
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
  String? groupDescription;

  Customer({this.id, this.code, this.company, this.chineseName, this.paymentterm, this.group, this.agentId, this.supervisorId, this.phone, this.address, this.status, this.tin, this.sst, this.createdAt, this.updatedAt, this.deletedAt, this.groupDescription});

  Customer.fromJson(Map<String, dynamic> json) {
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
    groupDescription = json['GroupDescription'];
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
    data['GroupDescription'] = this.groupDescription;
    return data;
  }
}
