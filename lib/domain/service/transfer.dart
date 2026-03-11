import 'package:ice/domain/model/driver.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/stock_transfer.dart';
import 'package:ice/domain/model/transferred_trip.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';

abstract class ITransfer {
  Future<List<TransferredTrip>> getTaskTransferList();

  Future<List<Driver>> getTaskTransferDrivers();

  Future<List<Trip>> getDriverTaskList(String driverId);

  Future<Result> pushTask(String driverId, List<String> taskIdList);

  Future<List<Driver>> getStockTransferDriverList();

  Future<StockTransferList> getStockTransferList();

  Future<Result> submitStockTransfer(String driverId, Map<Inventory, InventoryQty> productQty);

  Future<Result> updateTransferStatus(String transferId, TransferStatus status);
}
