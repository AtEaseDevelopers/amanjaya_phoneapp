import 'package:ice/domain/enum/trip_status.dart';
import 'package:ice/domain/model/driver.dart';
import 'package:ice/domain/model/inventory.dart';

class StockTransferList {
  final List<TransferStock> pendingList;
  final List<TransferStock> requestList;

  StockTransferList({required this.pendingList, required this.requestList});
}

class TransferStock {
  final String id;
  final Driver? toDriver;
  final Driver? fromDriver;
  final Inventory inventory;
  final TransferStatus status;
  final bool isPendingAction;

  TransferStock({
    required this.id,
    this.toDriver,
    this.fromDriver,
    required this.inventory,
    required this.status,
    required this.isPendingAction,
  });
}

enum TransferStatus { approve, rejected, pending, unknown }

extension TransferStatusExtension on TransferStatus {
  static TransferStatus parse(num? status) {
    if (status == 1) {
      return TransferStatus.pending;
    }
    if (status == 2) {
      return TransferStatus.approve;
    }
    if (status == 3) {
      return TransferStatus.rejected;
    }
    return TransferStatus.unknown;
  }

  int get id {
    switch (this) {
      case TransferStatus.approve:
        return 2;
      case TransferStatus.rejected:
        return 3;
      case TransferStatus.pending:
        return 1;
      case TransferStatus.unknown:
        return -1;
    }
  }

  String get name {
    switch (this) {
      case TransferStatus.approve:
        return "Accepted";
      case TransferStatus.rejected:
        return "Rejected";
      case TransferStatus.pending:
        return "Pending";
      case TransferStatus.unknown:
        return "";
    }
  }
}
