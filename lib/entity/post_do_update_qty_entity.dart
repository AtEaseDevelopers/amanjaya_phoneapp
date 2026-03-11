import 'dart:convert';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/extension/utility_extension.dart';

class PostDoUpdateQtyEntity extends ApiDictReturnedExecutor<PostDoUpdateQtyRequest, PostDoUpdateQtyResponse> {
  @override
  PostDoUpdateQtyResponse decodeResult(Map<String, dynamic> json) {
    return PostDoUpdateQtyResponse.fromJson(json);
  }

  @override
  String get path => "api/v1/driver/do-update-qty";

  @override
  Future<Map<String, dynamic>> run(PostDoUpdateQtyRequest request) async {
    final Map<String, dynamic> response = await utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "do_id": request.doId,
        "quantity": request.quantity,
      },
    );

    String _ = jsonEncode(response);
    return response;
  }
}

class PostDoUpdateQtyRequest {
  final String doId;
  final int quantity;

  PostDoUpdateQtyRequest({required this.doId, required this.quantity});
}

class PostDoUpdateQtyResponse {
  final bool ok;
  final String? message;

  PostDoUpdateQtyResponse({required this.ok, this.message});

  factory PostDoUpdateQtyResponse.fromJson(Map<String, dynamic> json) {
    return PostDoUpdateQtyResponse(
      ok: (json['status'] == true) || (json['ok'] == true),
      message: json['message']?.toString(),
    );
  }
}


