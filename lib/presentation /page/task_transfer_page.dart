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
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/transferred_trip.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/page/task_transfer_acknowledgement_page.dart';
import 'package:ice/presentation%20/page/task_transfer_details_page.dart';
import 'package:ice/presentation%20/page/task_transfer_list_page.dart';
import 'package:ice/presentation%20/page/task_transfer_review_page.dart';
import 'package:ice/presentation%20/page/task_transfer_select_customer_page.dart';
import 'package:ice/presentation%20/page/task_transfer_select_driver_page.dart';
import 'package:ice/presentation%20/widget/back_interceptor_router.dart';

class TaskTransferPage extends StatelessWidget {
  const TaskTransferPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UIProvider<TaskTransferViewModel>(
      viewModel: TaskTransferViewModel(),
      onBindReady: (model) {
        model.getTaskTransferList();
      },
      child: (model) {
        return BackInterceptorRouter(
          routes: () => TransferTaskRoute(),
        );
      },
    );
  }
}

class TransferTaskRoute extends IAdvanceGoRoutes {
  @override
  Future<String> get initialRouteName async => PageName.task_transfer_list.name;

  @override
  bool get isLogEnabled => false;

  @override
  Map<String, FutureOr<String?> Function(BuildContext p1, GoRouterState p2)> get registerMiddleware => {};

  @override
  Map<String, RouteItem> get registerRoutes => {
        PageName.task_transfer_list.name: RouteItem(
          path: PageName.task_transfer_list.name,
          builder: (state) => const TaskTransferListPage(),
        ),
        PageName.task_transfer_select_driver.name: RouteItem(
          path: PageName.task_transfer_select_driver.name,
          builder: (state) => const TaskTransferSelectDriverPage(),
        ),
        PageName.task_transfer_select_customer.name: RouteItem(
          path: PageName.task_transfer_select_customer.name,
          builder: (state) => const TaskTransferSelectCustomerPage(),
        ),
        PageName.task_transfer_review.name: RouteItem(
          path: PageName.task_transfer_review.name,
          builder: (state) => const TaskTransferReviewPage(),
        ),
        PageName.task_transfer_details.name: RouteItem(
          path: PageName.task_transfer_details.name,
          builder: (state) => TaskTransferDetailsPage(transferredTrip: state.extra as TransferredTrip),
        ),
        PageName.task_transfer_acknowledgement.name: RouteItem(
          path: PageName.task_transfer_acknowledgement.name,
          builder: (state) => TaskTransferAcknowledgementPage(result: state.extra as Result),
        )
      };

  @override
  List<RouteHierarchy> get routeHierarchy => [
        RouteHierarchy(PageName.task_transfer_list.name, "", []),
        RouteHierarchy(PageName.task_transfer_select_driver.name, "", []),
        RouteHierarchy(PageName.task_transfer_select_customer.name, "", []),
        RouteHierarchy(PageName.task_transfer_review.name, "", []),
        RouteHierarchy(PageName.task_transfer_details.name, "", []),
        RouteHierarchy(PageName.task_transfer_acknowledgement.name, "", []),
      ];
}

class TaskTransferViewModel extends ViewModel {
  final PersistentViewState<List<Driver>> drivers = PersistentViewState();

  final ViewState<Driver> selectedDriver = ViewState();

  final Map<String, Trip> selectedTrips = {};

  final PersistentViewState<List<TransferredTrip>> transferredTripList = PersistentViewState();

  TaskTransferViewModel() {
    drivers.setup(
      fetchData: () => services.transfer.getTaskTransferDrivers(),
      isEmpty: (list) => list.isEmpty,
    );

    transferredTripList.setup(
      fetchData: () => services.transfer.getTaskTransferList(),
      isEmpty: (list) => list.isEmpty,
    );
  }

  bool isTripSelected(Trip trip) {
    return selectedTrips.containsKey(trip.id);
  }

  Future<void> selectDriver(Driver driver) async {
    selectedDriver.onData(driver);
  }

  Future<void> getTaskTransferList() async {
    await transferredTripList.getData();
  }

  Future<void> refreshTaskTransferList() async {
    await transferredTripList.refresh();
  }

  Future<void> getDrivers() async {
    await drivers.getData();
  }

  Future<void> refreshDrivers() async {
    await drivers.refresh();
  }

  Future<void> selectTrip(Trip trip) async {
    if (selectedTrips.containsKey(trip.id) == false) {
      selectedTrips.addAll({trip.id: trip});
    }
    notifyListeners();
  }

  Future<void> unselectTrip(Trip trip) async {
    if (selectedTrips.containsKey(trip.id)) {
      selectedTrips.remove(trip.id);
    }
    notifyListeners();
  }

  Future<Result> pushTask() async {
    try {
      isBusy(true);
      Result result = await services.transfer.pushTask(selectedDriver.data?.id ?? "", selectedTrips.keys.toList());
      isBusy(false);
      if (result.isSuccess) {
        selectedTrips.clear();
      }
      return result;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return Result.error("", null);
  }
}
