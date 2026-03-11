import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/model/wastage.dart';
import 'package:ice/extension/utility_extension.dart';

class PostEndTripEntity extends ApiEmptyReturnedExecutor<PostEndTripRequest> {
  @override
  String get path => "api/v1/driver/trip/end";

  @override
  Future<Map<String, dynamic>> run(PostEndTripRequest request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "kelindan_id": request.kelindanId,
        "lorry_id": request.lorryId,
        "team_id": request.driverId,
        "cash": request.cash.amount,
        "wastage": request.wastage
            .map((e) => {
                  "product_id": e.inventory.id,
                  "quantity": e.quantity.amount,
                })
            .toList(),
        "public_bank": request.publicBank.amount,
        "hong_leong": request.hongLeong.amount,
      },
    );
  }
}

class PostEndTripRequest {
  final String kelindanId;
  final String lorryId;
  final String driverId;
  final Decimal cash;
  final Decimal advance;
  final Decimal publicBank;
  final Decimal hongLeong;
  final List<Wastage> wastage;

  PostEndTripRequest({required this.kelindanId, required this.lorryId, required this.driverId, required this.cash, required this.advance, required this.publicBank, required this.hongLeong, required this.wastage});
}
