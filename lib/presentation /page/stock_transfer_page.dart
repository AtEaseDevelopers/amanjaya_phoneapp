import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_one/app/router_scope.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:go_router/src/state.dart';
import 'package:ice/domain/model/driver.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/stock_transfer.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/page/dashborad_page.dart';
import 'package:ice/presentation%20/page/stock_transfer_acknowledgement_page.dart';
import 'package:ice/presentation%20/page/stock_transfer_confirmation_page.dart';
import 'package:ice/presentation%20/page/stock_transfer_details_page.dart';
import 'package:ice/presentation%20/page/stock_transfer_history_page.dart';
import 'package:ice/presentation%20/page/stock_transfer_select_stock_page.dart';
import 'package:ice/presentation%20/widget/back_interceptor_router.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';

class StockTransferPage extends StatelessWidget {
  const StockTransferPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UIProvider<StockTransferViewModel>(
      viewModel: StockTransferViewModel(),
      onBindReady: (model) {
        model.getDrivers();
        model.getStockTransferList();
      },
      child: (model) {
        return BackInterceptorRouter(
          routes: () => StockTransferRoutes(),
        );
      },
    );
  }
}

class StockTransferRoutes extends IAdvanceGoRoutes {
  @override
  Future<String> get initialRouteName async => PageName.stock_transfer_history.name;

  @override
  bool get isLogEnabled => false;

  @override
  Map<String, FutureOr<String?> Function(BuildContext p1, GoRouterState p2)> get registerMiddleware => {};

  @override
  Map<String, RouteItem> get registerRoutes => {
        PageName.stock_transfer_history.name: RouteItem(
          path: PageName.stock_transfer_history.name,
          builder: (state) => StockTransferHistoryPage(),
        ),
        PageName.stock_transfer_confirmation.name: RouteItem(
          path: PageName.stock_transfer_confirmation.name,
          builder: (state) => StockTransferConfirmationPage(),
        ),
        PageName.stock_transfer_select_stock.name: RouteItem(
          path: PageName.stock_transfer_select_stock.name,
          builder: (state) => StockTransferSelectStockPage(),
        ),
        PageName.stock_transfer_details.name: RouteItem(
          path: PageName.stock_transfer_details.name,
          builder: (state) => StockTransferDetailsPage(transfer: state.extra as TransferStock),
        ),
        PageName.stock_transfer_acknowledgement.name: RouteItem(
          path: PageName.stock_transfer_acknowledgement.name,
          builder: (state) => StockTransferAcknowledgementPage(result: state.extra as Result),
        )
      };

  @override
  // TODO: implement routeHierarchy
  List<RouteHierarchy> get routeHierarchy => [
        RouteHierarchy(PageName.stock_transfer_history.name, "", []),
        RouteHierarchy(PageName.stock_transfer_select_stock.name, "", []),
        RouteHierarchy(PageName.stock_transfer_confirmation.name, "", []),
        RouteHierarchy(PageName.stock_transfer_details.name, "", []),
        RouteHierarchy(PageName.stock_transfer_acknowledgement.name, "", []),
      ];
}

class StockTransferViewModel extends ViewModel {
  final PersistentViewState<List<Driver>> drivers = PersistentViewState();

  final ViewState<Driver> selectedDriver = ViewState();

  final ViewState<List<Inventory>> inventories = ViewState();

  final InventoryController inventoryController = InventoryController();

  final PersistentViewState<StockTransferList> stockTransferList = PersistentViewState();

  StockTransferViewModel() {
    drivers.setup(
      fetchData: () => services.transfer.getStockTransferDriverList(),
      isEmpty: (list) => list.isEmpty,
    );

    stockTransferList.setup(
      fetchData: () => services.transfer.getStockTransferList(),
    );
  }

  Future<void> getInventories() async {
    try {
      inventories.onBusy();
      List<Inventory> list = await services.inventory.getListOfInventories();
      inventories.onData(list);
      inventoryController.updateInventories(list);
    } catch (error) {
      inventories.onError(exception: error);
    }
  }

  Future<void> getDrivers() async {
    await drivers.getData();
  }

  Future<void> refreshDrivers() async {
    await drivers.refresh();
  }

  Future<void> selectDriver(Driver driver) async {
    selectedDriver.onData(driver);
  }

  Future<Result> submitStockTransfer() async {
    try {
      isBusy(true);
      Result result = await services.transfer.submitStockTransfer(selectedDriver.data?.id ?? "", inventoryController.selectedInventories);
      isBusy(false);
      refreshStockTransferList();
      return result;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return Result.error("", null);
  }

  Future<void> getStockTransferList() async {
    await stockTransferList.getData();
  }

  Future<void> refreshStockTransferList() async {
    await stockTransferList.refresh();
  }

  Future<bool> cancelTransfer(String transferId) async {
    try {
      isBusy(true);
      // bool success = await services.transfer.updateTransferStatus(transferId, TransferStatus.)
      isBusy(false);
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return false;
  }

  Future<Result> approveTransfer(String transferId) async {
    try {
      isBusy(true);
      Result result = await services.transfer.updateTransferStatus(transferId, TransferStatus.approve);
      isBusy(false);
      refreshStockTransferList();
      return result;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }
    return Result.error("", null);
  }

  Future<Result> rejectTransfer(String transferId) async {
    try {
      isBusy(true);
      Result result = await services.transfer.updateTransferStatus(transferId, TransferStatus.rejected);
      isBusy(false);
      refreshStockTransferList();
      return result;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return Result.error("", null);
  }
}
