import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/api_returned_executor.dart';
import 'package:ice/domain/model/stock_transfer.dart';
import 'package:ice/extension/utility_extension.dart';

class PostUpdateStockTransferEntity extends ApiEmptyReturnedExecutor<PostUpdateStockTransferRequest> {
  @override
  String get path => "api/v1/driver/stock/transfer/update";

  @override
  Future<Map<String, dynamic>> run(PostUpdateStockTransferRequest request) async {
    return utils.https.getRequest(
      baseUrl: utils.environment.baseUrl,
      headers: await headers,
      path: path,
      queryParameters: {
        "transfer_id": request.transferId,
        "status": request.status.id,
      },
    );
  }

  @override
  bool get isIgnoreStatus => true;
}

class PostUpdateStockTransferRequest {
  final String transferId;
  final TransferStatus status;

  PostUpdateStockTransferRequest({required this.transferId, required this.status});
}
