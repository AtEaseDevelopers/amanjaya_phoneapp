import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:dio/dio.dart';

// import 'package:redone_prepaid_app/extension/utility_extension.dart';
// import 'package:redone_prepaid_app/utils/authenticate.dart';

abstract class ApiReturnedExecutor<RequestType, ReturnedType, DecodeType> {
  bool? status;
  String? message;
  ReturnedType? data;

  Future<ReturnedType> execute(RequestType request) async {
    try {
      Map<String, dynamic> response = await run(request);
      status = response["result"];
      message = response["message"];
      if (!isIgnoreStatus && status == false) {
        throw BadRequestException(message: message);
      }
      print(response);
      return decodeResult(response["data"]);
    } catch (error) {
      if (error is BadRequestException) {
        if (error.extra != null) {
          Response response = error.extra;
          throw BadRequestException(message: response.data["message"]);
        } else {
          rethrow;
        }
      } else {
        rethrow;
      }
    }
  }

  Future<Map<String, dynamic>> run(RequestType request);

  ReturnedType decodeResult(DecodeType json);

  String get path;

  Future<Map<String, String>> get headers async => {
        "deviceID": "${await utils.device.identifier}",
        "deviceModel": "${await utils.device.model}",
        "deviceOS": "${await utils.device.os} ${await utils.device.osVersion}",
        "appVersion": await utils.device.versionName,
        "session": await services.authenticate.getUserToken(),
        // "Accept-Language": utils.translation.currentLocale.languageCode,
        // "LanguageCode": utils.translation.currentLocale.languageCode,
      };

  bool get isIgnoreStatus => false;
}

abstract class ApiEmptyReturnedExecutor<RequestType> extends ApiReturnedExecutor<RequestType, Null, Null> {
  @override
  Null decodeResult(Null json) {
    return null;
  }

  @override
  Future<Null> execute(RequestType request) async {
    try {
      Map<String, dynamic> response = await run(request);
      status = response["result"];
      message = response["message"];
      if (!isIgnoreStatus && status == false) {
        throw BadRequestException(message: message);
      }

      return null;
    } catch (error) {
      if (error is BadRequestException) {
        if (error.extra != null) {
          Response response = error.extra;
          throw BadRequestException(message: response.data["message"]);
        } else {
          rethrow;
        }
      } else {
        rethrow;
      }
    }
  }
}

abstract class ApiIntReturnedExecutor<RequestType> extends _ApiPrimitiveReturnedExecutor<RequestType, int> {}

abstract class ApiBoolReturnedExecutor<RequestType> extends _ApiPrimitiveReturnedExecutor<RequestType, bool> {}

abstract class ApiDoubleReturnedExecutor<RequestType> extends _ApiPrimitiveReturnedExecutor<RequestType, double> {}

abstract class ApiStringReturnedExecutor<RequestType> extends _ApiPrimitiveReturnedExecutor<RequestType, String?> {}

abstract class _ApiPrimitiveReturnedExecutor<RequestType, ReturnedType> extends ApiReturnedExecutor<RequestType, ReturnedType?, ReturnedType?> {
  @override
  ReturnedType? decodeResult(ReturnedType? json) {
    return json;
  }
}

abstract class ApiListReturnedExecutor<RequestType, ReturnedType> extends ApiReturnedExecutor<RequestType, ReturnedType, List> {}

abstract class ApiDictReturnedExecutor<RequestType, ReturnedType> extends ApiReturnedExecutor<RequestType, ReturnedType, Map<String, dynamic>> {}
