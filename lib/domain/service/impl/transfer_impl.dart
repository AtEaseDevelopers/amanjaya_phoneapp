import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/enum/trip_status.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/driver.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/stock_transfer.dart';
import 'package:ice/domain/model/transferred_trip.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/domain/service/transfer.dart';
import 'package:ice/entity/get_stock_transfer_list_entity.dart';
import 'package:ice/entity/get_task_transfer_driver_list_entity.dart';
import 'package:ice/entity/get_task_transfer_list_entity.dart';
import 'package:ice/entity/get_transfer_stock_driver_list_entity.dart';
import 'package:ice/entity/post_push_task_entity.dart';
import 'package:ice/entity/post_request_transfer_stock_entity.dart';
import 'package:ice/entity/post_task_transfer_driver_task_list_entity.dart';
import 'package:ice/entity/post_update_stock_transfer_entity.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';

class TransferImpl extends ITransfer {
  @override
  Future<List<TransferredTrip>> getTaskTransferList() async {
    GetTaskTransferListEntity entity = GetTaskTransferListEntity();
    List<GetTaskTransferListResponse> list = await entity.execute(null);
    return list
        .map(
          (e) => TransferredTrip(
            id: e.id?.toString() ?? "",
            trip: Trip(
              id: e.task?.id?.toString() ?? "",
              company: Company(
                id: e.task?.customer?.id?.toString() ?? "",
                code: e.task?.customer?.code ?? "",
                name: e.task?.customer?.company ?? "",
                alternativeName: e.task?.customer?.chineseName ?? "",
                address: e.task?.customer?.address ?? "",
                telNo: e.task?.customer?.phone ?? "",
                credit: Credit.parse(0),
                transactions: [],
              ),
              isTransfer: e.task?.based == 0,
              status: TripStatusExtension.parse(e.task?.status),
              inventoryPrice: [],
              campaignInventory: null, specialOffers: [],
            ),
            toDriver: Driver(id: e.todriver?.id?.toString() ?? "", name: e.todriver?.name ?? ""),
            date: utils.dateTime.parse(format: "dd-MM-yyyy HH:mm:ss", dateTime: e.date),
          ),
        )
        .toList();
  }

  @override
  Future<List<Driver>> getTaskTransferDrivers() async {
    GetTaskTransferDriverListEntity entity = GetTaskTransferDriverListEntity();
    List<GetTaskTransferDriverListResponse> response = await entity.execute(null);

    return response
        .map((e) => Driver(
              id: e.id?.toString() ?? "",
              name: e.name ?? "",
            ))
        .toList();
  }

  @override
  Future<List<Trip>> getDriverTaskList(String driverId) async {
    PostTaskTransferDriverTaskListEntity entity = PostTaskTransferDriverTaskListEntity();
    List<PostTaskTransferDriverTaskListResponse> response = await entity.execute(PostTaskTransferDriverTaskListRequest(driverId: driverId));

    return [];
  }

  @override
  Future<Result> pushTask(String driverId, List<String> taskIdList) async {
    PostPushTaskEntity entity = PostPushTaskEntity();
    await entity.execute(PostPushTaskRequest(driverId: driverId, taskIdList: taskIdList));

    return Result.success(entity.message ?? "", null);
  }

  @override
  Future<List<Driver>> getStockTransferDriverList() async {
    GetTransferStockDriverListEntity entity = GetTransferStockDriverListEntity();
    List<GetTransferStockDriverListResponse> list = await entity.execute(null);

    return list.map((e) => Driver(id: e.driverId?.toString() ?? "", name: e.name ?? "")).toList();
  }

  @override
  Future<Result> submitStockTransfer(String driverId, Map<Inventory, InventoryQty> productQty) async {
    PostRequestTransferStockEntity entity = PostRequestTransferStockEntity();
    await entity.execute(PostRequestTransferStockRequest(driverId: driverId, productQty: productQty));

    return Result.success(entity.message ?? "", null);
  }

  @override
  Future<StockTransferList> getStockTransferList() async {
    GetStockTransferListEntity entity = GetStockTransferListEntity();
    GetStockTransferListResponse response = await entity.execute(null);

    return StockTransferList(
      pendingList: response.pending?.map(
            (e) {
              TransferStatus status = TransferStatusExtension.parse(e.status);
              return TransferStock(
                id: e.id?.toString() ?? "",
                fromDriver: Driver(id: e.fromdriver?.id?.toString() ?? "", name: e.fromdriver?.name ?? ""),
                inventory: Inventory(
                  id: e.product?.id?.toString() ?? "",
                  name: e.product?.name ?? "",
                  price: Decimal.value(0),
                  unit: Decimal.value(e.quantity, decimal: 0),
                  type: InventoryType.ice,
                ),
                status: status,
                isPendingAction: status == TransferStatus.pending,
              );
            },
          ).toList() ??
          [],
      requestList: response.request?.map(
            (e) {
              TransferStatus status = TransferStatusExtension.parse(e.status);
              return TransferStock(
                id: e.id?.toString() ?? "",
                toDriver: Driver(id: e.todriver?.id?.toString() ?? "", name: e.todriver?.name ?? ""),
                inventory: Inventory(
                  id: e.product?.id?.toString() ?? "",
                  name: e.product?.name ?? "",
                  price: Decimal.value(0),
                  unit: Decimal.value(e.quantity, decimal: 0),
                  type: InventoryType.ice,
                ),
                status: status,
                isPendingAction: false,
              );
            },
          ).toList() ??
          [],
    );
  }

  @override
  Future<Result> updateTransferStatus(String transferId, TransferStatus status) async {
    PostUpdateStockTransferEntity entity = PostUpdateStockTransferEntity();
    await entity.execute(PostUpdateStockTransferRequest(transferId: transferId, status: status));

    return Result.success(entity.message ?? "", null);
  }
}
