import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/transaction_history.dart';

abstract class IInventory {
  Future<List<Inventory>> getListOfInventories();

  Future<List<InventoryTransaction>> getListOfOutgoingInventoryTransaction(DateTime date);

  Future<List<InventoryTransaction>> getListOfIncomingInventoryTransaction(DateTime date);

  Future<List<TransactionHistory>> getTransactionHistory(DateTime date);

  Future<Result<String>> selfAssignStock(Map<Inventory, Credit> inventories);

  Future<List<Inventory>> getAllProduct();
}
