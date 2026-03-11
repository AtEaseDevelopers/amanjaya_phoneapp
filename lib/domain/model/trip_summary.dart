import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/model/inventory.dart';

class TripSummary {
  final Decimal sales;
  final Decimal cash;
  final Decimal credit;
  final Decimal ewallet;
  final Decimal cashLeft;
  final Decimal cheque;
  final Decimal bankIn;
  final Decimal creditDeducted;
  final Decimal paidForOrder;
  final Decimal returnsAmount;
  final Decimal publicBank;
  final Decimal hongLeong;
  final Decimal advance;
  final List<Inventory> inventorySold;
  final List<Inventory> wastageList;
  final List<TripInfo> tripInfo;
  final List<Inventory> tongList;
  final int productSoldIce;
  final int productSoldDetergent;
  final int? totalProductSoldOverride;

  int get totalProductSold {
    if (totalProductSoldOverride != null) {
      return totalProductSoldOverride ?? 0;
    }
    if (inventorySold.isEmpty) {
      return 0;
    }

    if (inventorySold.length == 1) {
      return inventorySold.first.unit.amount.toInt();
    }

    return inventorySold.map((e) => e.unit.amount.toInt()).toList().reduce((a, b) => a + b).toInt();
  }

  TripSummary({
    required this.sales,
    required this.cash,
    required this.credit,
    required this.ewallet,
    required this.cashLeft,
    required this.cheque,
    required this.bankIn,
    required this.creditDeducted,
    required this.paidForOrder,
    required this.returnsAmount,
    required this.publicBank,
    required this.hongLeong,
    required this.advance,
    required this.inventorySold,
    required this.tripInfo,
    required this.wastageList,
    required this.tongList,
    required this.productSoldIce,
    required this.productSoldDetergent,
    this.totalProductSoldOverride,
  });
}

class TripInfo {
  final String driver;
  final String lorryNo;
  final String kelindan;
  final String team;

  TripInfo({required this.driver, required this.lorryNo, required this.kelindan, required this.team});
}
