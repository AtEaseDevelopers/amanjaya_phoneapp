import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/extension/service_extension.dart';

class InventoryProvider extends StatelessWidget {
  const InventoryProvider({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return UIProvider<InventoryViewModel>(
      onBindReady: (model) {
        model.getInventories();
      },
      child: (model) {
        return child;
      },
    );
  }
}

class InventoryScope extends StatelessWidget {
  const InventoryScope({super.key, required this.child, this.onBindReady});

  final Function(InventoryViewModel)? onBindReady;

  final Widget Function(InventoryViewModel) child;

  @override
  Widget build(BuildContext context) {
    return UIProvider<InventoryViewModel>(
      onBindReady: onBindReady,
      child: (model) {
        return child(model);
      },
    );
  }
}

class InventoryViewModel extends ViewModel {
  final PersistentViewState<List<Inventory>> inventories = PersistentViewState();

  InventoryViewModel() {
    inventories.setup(
      fetchData: () => services.inventory.getListOfInventories(),
      isEmpty: (list) => list.isEmpty,
    );
  }

  Future<void> getInventories() async {
    await inventories.getData();
  }

  Future<void> refreshInventories() async {
    await inventories.refresh();
  }

  Future<bool> updateInventoriesAfterDelivery(List<FocInventory> inventories) async {
    Map<String, int> deductCount = {};

    for (var e in inventories) {
      int count = deductCount[e.inventory.id] ?? 0;
      int total = count + e.inventory.unit.amount.toInt();

      deductCount[e.inventory.id] = total;
    }

    List<Inventory> temp = this.inventories.data ?? [];

    for (var key in deductCount.keys) {
      int index = temp.indexWhere((e) => e.id == key);
      temp[index] = temp[index].copyWith(unit: Decimal.value(temp[index].unit.amount.toInt() - (deductCount[key] ?? 0)));
    }

    this.inventories.onData(temp);

    return true;
  }

  Future<void> clearCache() async {
    inventories.onEmpty();
  }
}
