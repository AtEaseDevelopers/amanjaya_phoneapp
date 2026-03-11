import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class GetTaskTransferDriverListEntity extends ApiListReturnedExecutor<void, List<GetTaskTransferDriverListResponse>> {
  @override
  List<GetTaskTransferDriverListResponse> decodeResult(List json) {
    return List.from(json).map((e) => GetTaskTransferDriverListResponse.fromJson(e)).toList();
  }

  @override
  String get path => "api/v1/driver/task/listdriver";

  @override
  Future<Map<String, dynamic>> run(void request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
    );
  }
}

class GetTaskTransferDriverListResponse {
  num? id;
  String? employeeid;
  String? name;
  String? ic;
  String? phone;
  String? commissionrate;
  String? bankdetails1;
  String? bankdetails2;
  String? firstvaccine;
  String? secondvaccine;
  num? temperature;
  num? status;
  String? remark;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? session;
  String? invoiceRunningnumber;

  GetTaskTransferDriverListResponse(
      {this.id,
        this.employeeid,
        this.name,
        this.ic,
        this.phone,
        this.commissionrate,
        this.bankdetails1,
        this.bankdetails2,
        this.firstvaccine,
        this.secondvaccine,
        this.temperature,
        this.status,
        this.remark,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.session,
        this.invoiceRunningnumber});

  GetTaskTransferDriverListResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeid = json['employeeid'];
    name = json['name'];
    ic = json['ic'];
    phone = json['phone'];
    commissionrate = json['commissionrate'];
    bankdetails1 = json['bankdetails1'];
    bankdetails2 = json['bankdetails2'];
    firstvaccine = json['firstvaccine'];
    secondvaccine = json['secondvaccine'];
    temperature = json['temperature'];
    status = json['status'];
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    session = json['session'];
    invoiceRunningnumber = json['invoice_runningnumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['employeeid'] = this.employeeid;
    data['name'] = this.name;
    data['ic'] = this.ic;
    data['phone'] = this.phone;
    data['commissionrate'] = this.commissionrate;
    data['bankdetails1'] = this.bankdetails1;
    data['bankdetails2'] = this.bankdetails2;
    data['firstvaccine'] = this.firstvaccine;
    data['secondvaccine'] = this.secondvaccine;
    data['temperature'] = this.temperature;
    data['status'] = this.status;
    data['remark'] = this.remark;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['session'] = this.session;
    data['invoice_runningnumber'] = this.invoiceRunningnumber;
    return data;
  }
}
