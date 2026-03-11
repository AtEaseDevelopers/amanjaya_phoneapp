import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/transaction_history.dart';
import 'package:ice/domain/service/inventory.dart';
import 'package:ice/entity/get_check_trip_entity.dart';
import 'package:ice/entity/get_stock_list_entity.dart';
import 'package:ice/entity/post_get_product_entity.dart';
import 'package:ice/entity/post_self_stock_in_entity.dart';
import 'package:ice/entity/post_stock_transaction_entity.dart';
import 'package:ice/extension/service_extension.dart';

class InventoryImpl extends IInventory {
  @override
  Future<List<InventoryTransaction>> getListOfIncomingInventoryTransaction(DateTime date) async {
    PostStockTransactionEntity entity = PostStockTransactionEntity();
    await entity.execute(PostStockTransactionRequest(dateTime: date));

    return [
      InventoryTransaction(id: utils.strings.generateRandomId(), name: "name", quantity: Credit.parse(1)),
      InventoryTransaction(id: utils.strings.generateRandomId(), name: "name", quantity: Credit.parse(1)),
      InventoryTransaction(id: utils.strings.generateRandomId(), name: "name", quantity: Credit.parse(1)),
    ];
  }

  @override
  Future<List<Inventory>> getListOfInventories() async {
    GetStockListEntity entity = GetStockListEntity();
    try {
      List<GetStockListResponse> list = await entity.execute(null);

      return list
          .map(
            (e) => Inventory(
              id: e.productId?.toString() ?? "",
              name: e.name ?? "",
              price: Decimal.value(double.parse(((e.price ?? 0) as num).toDouble().toStringAsFixed(2))),
              unit: Decimal.value(e.quantity, decimal: 0),
              type: InventoryTypeExtension.parse(e.type),
            ),
          )
          .toList();
    } catch (error) {
      if (error is UnAuthException) {
        throw BadRequestException(message: error.message);
      } else {
        rethrow;
      }
    }

    return [];
  }

  @override
  Future<List<InventoryTransaction>> getListOfOutgoingInventoryTransaction(DateTime date) async {
    return [
      InventoryTransaction(id: utils.strings.generateRandomId(), name: "name", quantity: Credit.parse(1)),
      InventoryTransaction(id: utils.strings.generateRandomId(), name: "name", quantity: Credit.parse(1)),
      InventoryTransaction(id: utils.strings.generateRandomId(), name: "name", quantity: Credit.parse(1)),
    ];
  }

  @override
  Future<List<TransactionHistory>> getTransactionHistory(DateTime date) async {
    PostStockTransactionEntity entity = PostStockTransactionEntity();
    List<PostStockTransactionResponse> list = await entity.execute(PostStockTransactionRequest(dateTime: date));

    OpeningTransaction open = OpeningTransaction(transaction: list.where((e) => e.type == 0).map((e) => InventoryTransaction(id: e.id?.toString() ?? "", name: e.name ?? "", quantity: Credit.parse(e.quantity, decimal: 0))).toList());
    StockInTransaction stockIn = StockInTransaction(transaction: list.where((e) => e.type == 1).map((e) => InventoryTransaction(id: e.id?.toString() ?? "", name: e.name ?? "", quantity: Credit.parse(e.quantity, decimal: 0))).toList());
    StockOutTransaction stockOut = StockOutTransaction(transaction: list.where((e) => e.type == 2).map((e) => InventoryTransaction(id: e.id?.toString() ?? "", name: e.name ?? "", quantity: Credit.parse(e.quantity, decimal: 0))).toList());
    InvoiceTransaction invoice = InvoiceTransaction(transaction: list.where((e) => e.type == 3).map((e) => InventoryTransaction(id: e.id?.toString() ?? "", name: e.name ?? "", quantity: Credit.parse(e.quantity, decimal: 0))).toList());
    TransferTransaction transfer = TransferTransaction(transaction: list.where((e) => e.type == 4).map((e) => InventoryTransaction(id: e.id?.toString() ?? "", name: e.name ?? "", quantity: Credit.parse(e.quantity, decimal: 0))).toList());

    return [open, stockIn, stockOut, invoice, transfer];
  }

  @override
  Future<Result<String>> selfAssignStock(Map<Inventory, Credit> inventories) async {
    GetCheckTripEntity entity = GetCheckTripEntity();
    GetCheckTripResponse response = await entity.execute(null);

    String lorryId = response.trip?.lorryId?.toString() ?? "";

    {
      PostSelfStockInEntity entity = PostSelfStockInEntity();
      await entity.execute(PostSelfStockInRequeset(lorryId: lorryId, inventories: inventories));

      return Result.success(entity.message ?? "", null);
    }

    return Result.error("", null);
  }

  @override
  Future<List<Inventory>> getAllProduct() async {
    PostGetProductEntity entity = PostGetProductEntity();
    List<PostGetProductResponse> response = await entity.execute(PostGetProductRequest(customerId: ""));

    return response
        .map(
          (e) => Inventory(
            id: e.id?.toString() ?? "",
            name: e.name ?? "",
            price: Decimal.value(e.price),
            unit: Decimal.value(0),
            type: InventoryTypeExtension.parse(e.type),
          ),
        )
        .toList();
  }
}
