import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/extension/utility_extension.dart';

class PostSelfStockInEntity extends ApiEmptyReturnedExecutor<PostSelfStockInRequeset> {
  @override
  String get path => "api/v1/driver/stock/add";

  @override
  Future<Map<String, dynamic>> run(PostSelfStockInRequeset request) async {
    return utils.https.postRequest(
      baseUrl: utils.environment.baseUrl,
      path: path,
      headers: await headers,
      data: {
        "lorry_id": request.lorryId,
        "productdetail": request.inventories.keys
            .map(
              (e) => {
                "product_id": e.id,
                "quantity": request.inventories[e]?.amount,
              },
            )
            .toList(),
      },
    );
  }
}

class PostSelfStockInRequeset {
  final String lorryId;
  final Map<Inventory, Credit> inventories;

  PostSelfStockInRequeset({required this.lorryId, required this.inventories});
}
