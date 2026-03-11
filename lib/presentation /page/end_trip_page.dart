import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_one/app/router_scope.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:go_router/src/state.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/page/end_trip_confirmation_page.dart';
import 'package:ice/presentation%20/page/select_wastage_page.dart';
import 'package:ice/presentation%20/widget/back_interceptor_router.dart';

class EndTripPage extends StatelessWidget {
  const EndTripPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UIProvider<EndTripViewModel>(
      viewModel: EndTripViewModel(),
      child: (model) {
        return Scaffold(
          body: BackInterceptorRouter(routes: () => EndTripRoute()),
        );
      },
    );
  }
}

class EndTripRoute extends IAdvanceGoRoutes {
  @override
  Future<String> get initialRouteName async => PageName.select_wastage.name;

  @override
  bool get isLogEnabled => false;

  @override
  Map<String, FutureOr<String?> Function(BuildContext p1, GoRouterState p2)> get registerMiddleware => {};

  @override
  Map<String, RouteItem> get registerRoutes => {
        PageName.select_wastage.name: RouteItem(
          path: PageName.select_wastage.name,
          builder: (state) => const SelectWastagePage(),
        ),
        PageName.end_trip_confirmation.name: RouteItem(
          path: PageName.end_trip_confirmation.name,
          builder: (context) => const EndTripConfirmationPage(),
        ),
      };

  @override
  List<RouteHierarchy> get routeHierarchy => [
        RouteHierarchy(PageName.select_wastage.name, "", []),
        RouteHierarchy(PageName.end_trip_confirmation.name, "", []),
      ];
}
