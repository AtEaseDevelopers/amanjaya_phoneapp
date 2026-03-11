import 'package:ice/api_returned_executor.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/extension/utility_extension.dart';
import 'dart:convert';

class ConvertDoEntity
    extends ApiDictReturnedExecutor<ConvertDoRequest, ConvertDoResponse> {
  @override
  String get path => "api/v1/driver/convert-do";

  @override
  ConvertDoResponse decodeResult(dynamic json) {
    // Defensive: handle both Map and List

    return ConvertDoResponse();
  }

  @override
  Future<Map<String, dynamic>> run(ConvertDoRequest request) async {
    Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "do_ids": request.doIds,
        "payment_method": request.paymentMethod.typeId,
      },
    );

    print(jsonEncode(response));
    // Make sure this is a Map<String, dynamic>
    if (response is Map<String, dynamic>) {
      return response;
    }

    // Handle unexpected response type
    throw Exception(
        "Expected Map<String, dynamic> from postRequest, but got ${response.runtimeType}");
  }
}

class ConvertDoRequest {
  final List<String> doIds;
  final PaymentMethod paymentMethod;
  ConvertDoRequest({required this.doIds, required this.paymentMethod});
}

class ConvertDoResponse {}
