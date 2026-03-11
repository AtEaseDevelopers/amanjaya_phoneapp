import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/statistic.dart';
import 'package:ice/domain/model/trip_summary.dart';
import 'package:ice/domain/service/dashboard.dart';
import 'package:ice/entity/post_dashboard_entity.dart';

class DashboardImpl extends IDashboard {
  @override
  Future<List<Statistic>> getListOfStatistic() async {
    PostDashboardEntity entity = PostDashboardEntity();
    PostDashboardResponse response = await entity.execute(PostDashboardRequest(date: DateTime.now()));

    return [
      Statistic(id: utils.strings.generateRandomId(), name: "Sales (RM)", value: Decimal.value(response.sales)),
      Statistic(id: utils.strings.generateRandomId(), name: "Payment Collected (RM)", value: Decimal.value(response.cash)),
      Statistic(id: utils.strings.generateRandomId(), name: "Product Sold", value: Decimal.value(2, decimal: 0)),
      Statistic(id: utils.strings.generateRandomId(), name: "Credit Note (RM)", value: Decimal.value(2, decimal: 0)),
    ];
  }

  @override
  Future<Credit> getTotalCreditNote() async {
    return Credit(isNegative: false, value: Decimal.value(324));
  }

  @override
  Future<TripSummary> getTripSummary() async {
    PostDashboardEntity entity = PostDashboardEntity();
    PostDashboardResponse response = await entity.execute(PostDashboardRequest(date: DateTime.now()));

    Decimal advanceAmount() {
      double amount = 0;
      response.trip?.forEach((e) {
        amount += e.advanceAmount ?? 0;
      });
      return Decimal.value(amount);
    }

    return TripSummary(
      sales: Decimal.value(response.sales),
      cash: Decimal.value(response.cash),
      credit: Decimal.value(response.credit),
      creditDeducted: Decimal.value(response.offset),
      paidForOrder: Decimal.value(response.paid),
      returnsAmount: Decimal.value(response.returnsAmount),
      inventorySold: response.productsold?.details?.map((e) {
            return Inventory(
              id: "",
              name: e.name ?? "",
              price: Decimal.value(e.price),
              unit: Decimal.value(e.quantity, decimal: 0),
              type: InventoryType.ice,
            );
          }).toList() ??
          [],
      tongList: response.tong?.map((e) {
            return Inventory(
              id: "",
              name: e.name ?? "",
              price: Decimal.value(0),
              unit: Decimal.value(e.quantity, decimal: 0),
              type: InventoryType.detergent,
            );
          }).toList() ??
          [],
      tripInfo: response.trip
              ?.map((e) => TripInfo(
                    driver: e.driverName ?? "",
                    lorryNo: e.lorryno ?? "",
                    kelindan: e.kelindanName ?? "",
                    team: e.teamName ?? "",
                  ))
              .toList() ??
          [],
      wastageList: response.wastage?.map((e) {
            return Inventory(
              id: "",
              name: e.name ?? "",
              price: Decimal.value(0),
              unit: Decimal.value(e.quantity, decimal: 0),
              type: InventoryType.ice,
            );
          }).toList() ??
          [],
      ewallet: Decimal.value(response.tng),
      cashLeft: Decimal.value(response.cashLeft),
      cheque: Decimal.value(response.cheque),
      bankIn: Decimal.value(response.bankIn),
      publicBank: Decimal.value(response.publicBank),
      hongLeong: Decimal.value(response.hongLeong),
      advance: advanceAmount(),
      productSoldIce: (response.productSoldIce ?? 0).toInt(),
      productSoldDetergent: (response.productSoldDetergent ?? 0).toInt(),
      totalProductSoldOverride: (response.productsold?.totalQuantity ?? 0).toInt(),
    );
  }
}
