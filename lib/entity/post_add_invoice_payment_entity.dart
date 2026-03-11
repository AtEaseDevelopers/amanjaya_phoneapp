import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/extension/utility_extension.dart';

class PostAddInvoicePaymentEntity extends ApiDictReturnedExecutor<PostAddInvoicePaymentRequest, PostAddInvoicePaymentResponse> {
  @override
  String get path => "api/v1/driver/invoicepayment";

  @override
  Future<Map<String, dynamic>> run(PostAddInvoicePaymentRequest request) async {
    Map<String, dynamic> data = {
      "remark": request.remark,
      "date": utils.dateTime.format(format: "yyyy-MM-dd HH:mm:ss", dateTime: request.date),
      "customer_id": request.customerId,
      "type": request.paymentMethod.typeId,
      "amount": request.amount.amount,
      "cheque_no": request.chequeNo,
       "invoice_id": request.invoiceIds
    };
    
    // Add invoice_ids if available
    if (request.invoiceIds != null && request.invoiceIds!.isNotEmpty) {
      data["invoice_ids"] = request.invoiceIds;
    }
    
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: data,
    );

    String json = jsonEncode(response);

    return response;
  }

  @override
  PostAddInvoicePaymentResponse decodeResult(Map<String, dynamic> json) {
    return PostAddInvoicePaymentResponse.fromJson(json);
  }
}

class PostAddInvoicePaymentRequest {
  final DateTime date;
  final String remark;
  final Decimal amount;
  final String chequeNo;
  final String customerId;
  final PaymentMethod paymentMethod;
  final List<String>? invoiceIds; // Added to support multiple invoice selection

  PostAddInvoicePaymentRequest({
    required this.date,
    required this.remark,
    required this.amount,
    required this.chequeNo,
    required this.customerId,
    required this.paymentMethod,
    this.invoiceIds, // Optional parameter for selected invoice IDs
  });
}


class PostAddInvoicePaymentResponse {
  num? id;
  num? invoiceId;
  num? type;
  String? chequeno;
  num? customerId;
  num? amount;
  num? status;
  String? attachment;
  num? driverId;
  num? userId;
  String? approveBy;
  String? approveAt;
  String? remark;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? paymentNo;
  num? newcredit;

  PostAddInvoicePaymentResponse({this.id, this.invoiceId, this.type, this.chequeno, this.customerId, this.amount, this.status, this.attachment, this.driverId, this.userId, this.approveBy, this.approveAt, this.remark, this.createdAt, this.updatedAt, this.deletedAt, this.paymentNo, this.newcredit});

  PostAddInvoicePaymentResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    invoiceId = json['invoice_id'];
    type = json['type'];
    chequeno = json['chequeno'];
    customerId = json['customer_id'];
    amount = json['amount'];
    status = json['status'];
    attachment = json['attachment'];
    driverId = json['driver_id'];
    userId = json['user_id'];
    approveBy = json['approve_by'];
    approveAt = json['approve_at'];
    remark = json['remark'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    paymentNo = json['payment_no'];
    newcredit = json['newcredit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['invoice_id'] = this.invoiceId;
    data['type'] = this.type;
    data['chequeno'] = this.chequeno;
    data['customer_id'] = this.customerId;
    data['amount'] = this.amount;
    data['status'] = this.status;
    data['attachment'] = this.attachment;
    data['driver_id'] = this.driverId;
    data['user_id'] = this.userId;
    data['approve_by'] = this.approveBy;
    data['approve_at'] = this.approveAt;
    data['remark'] = this.remark;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    data['payment_no'] = this.paymentNo;
    data['newcredit'] = this.newcredit;
    return data;
  }
}
