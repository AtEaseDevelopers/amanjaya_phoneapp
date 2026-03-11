import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_one/app/router_scope.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/view_ready.dart';
import 'package:go_router/src/state.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/page/order_confirmation_page.dart';
import 'package:ice/presentation%20/page/order_pending_page.dart';
import 'package:ice/presentation%20/page/order_success_page.dart';
import 'package:ice/presentation%20/page/select_product_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/back_interceptor_router.dart';

class NewOrderPage extends StatelessWidget {
  const NewOrderPage({super.key, required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    return UIProvider<NewOrderViewModel>(
      viewModel: NewOrderViewModel(trip: trip),
      child: (model) {
        return BackInterceptorRouter(
          routes: () => NewOrderRoutes(),
        );
      },
    );
  }
}

class NewOrderRoutes extends IAdvanceGoRoutes {
  @override
  Future<String> get initialRouteName async => PageName.select_product.name;

  @override
  bool get isLogEnabled => false;

  @override
  Map<String, FutureOr<String?> Function(BuildContext p1, GoRouterState p2)> get registerMiddleware => {};

  @override
  Map<String, RouteItem> get registerRoutes => {
        PageName.select_product.name: RouteItem(
          path: PageName.select_product.name,
          builder: (state) => const SelectProductPage(),
        ),
        PageName.order_confirmation.name: RouteItem(
          path: PageName.order_confirmation.name,
          builder: (state) => const OrderConfirmationPage(),
        ),
        PageName.order_success.name: RouteItem(
          path: PageName.order_success.name,
          builder: (state) => OrderSuccessPage(
            result: state.extra as Result<PaymentResult>,
          ),
        ),
        PageName.order_pending.name: RouteItem(
          path: PageName.order_pending.name,
          builder: (state) => OrderPendingPage(
            result: state.extra as Result,
          ),
        )
      };

  @override
  List<RouteHierarchy> get routeHierarchy => [
        RouteHierarchy(PageName.select_product.name, "", []),
        RouteHierarchy(PageName.order_confirmation.name, "", []),
        RouteHierarchy(PageName.order_success.name, "", []),
        RouteHierarchy(PageName.order_pending.name, "", []),
      ];
}
