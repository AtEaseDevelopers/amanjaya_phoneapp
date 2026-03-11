import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/dependency/viewmodel_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/extension/viewmodel_extension.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';

class ReturnViewModel extends ViewModel {
  final Trip trip;
  final ViewState<List<Inventory>> inventories = ViewState();
  final InventoryController inventoryController = InventoryController();
  final TextEditingController remarkCtrl = TextEditingController();

  ReturnViewModel({required this.trip});

  Future<void> getProducts() async {
    try {
      inventories.onBusy();
      List<Inventory> list = await services.inventory.getAllProduct();
      List<Inventory> normalized = list
          .map(
            (e) => Inventory(
              id: e.id,
              name: e.name,
              price: e.price,
              unit: Decimal.value(9999, decimal: 0),
              type: e.type,
            ),
          )
          .toList();
      inventories.onData(normalized);
      inventoryController.updateInventories(normalized);
    } catch (error) {
      inventories.onError(exception: error);
    }
  }

  List<Inventory> get selectedInventories {
    List<Inventory> list = [];
    inventoryController.selectedInventories.forEach((inventory, qty) {
      list.add(
        Inventory(
          id: inventory.id,
          name: inventory.name,
          price: inventory.price,
          unit: Decimal.value(qty.selectedQty, decimal: 0),
          type: inventory.type,
        ),
      );
    });
    return list;
  }

  Decimal get totalReturn => inventoryController.totalPrice;

  Future<Result<String>> submitReturn() async {
    if (inventoryController.totalItems == 0) {
      return Result.error(utils.translation.string(Label.return_text_emptycart), null);
    }
    isBusy(true);
    Result<String> result = await services.delivery.createReturn(
      trip,
      selectedInventories,
      PaymentMethod.credit,
      remarkCtrl.text,
    );
    if (result.isSuccess) {
      await viewModels.trip.refreshTrips();
    }
    isBusy(false);
    return result;
  }
}
