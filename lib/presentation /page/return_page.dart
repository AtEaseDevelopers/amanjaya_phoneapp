import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_one/app/router_scope.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:go_router/src/state.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/page/return_select_product_page.dart';
import 'package:ice/presentation%20/page/return_summary_page.dart';
import 'package:ice/presentation%20/widget/back_interceptor_router.dart';
import 'package:ice/viewmodel/return_viewmodel.dart';

class ReturnPage extends StatelessWidget {
  const ReturnPage({super.key, required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    return UIProvider<ReturnViewModel>(
      viewModel: ReturnViewModel(trip: trip),
      child: (model) {
        return BackInterceptorRouter(
          routes: () => ReturnRoutes(),
        );
      },
    );
  }
}

class ReturnRoutes extends IAdvanceGoRoutes {
  @override
  Future<String> get initialRouteName async => PageName.return_select_product.name;

  @override
  bool get isLogEnabled => false;

  @override
  Map<String, FutureOr<String?> Function(BuildContext p1, GoRouterState p2)> get registerMiddleware => {};

  @override
  Map<String, RouteItem> get registerRoutes => {
        PageName.return_select_product.name: RouteItem(
          path: PageName.return_select_product.name,
          builder: (state) => const ReturnSelectProductPage(),
        ),
        PageName.return_summary.name: RouteItem(
          path: PageName.return_summary.name,
          builder: (state) => const ReturnSummaryPage(),
        ),
      };

  @override
  List<RouteHierarchy> get routeHierarchy => [
        RouteHierarchy(PageName.return_select_product.name, "", []),
        RouteHierarchy(PageName.return_summary.name, "", []),
      ];
}
