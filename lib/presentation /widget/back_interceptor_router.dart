import 'package:flutter/material.dart';
import 'package:flutter_one/app/router_scope.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:get_it/get_it.dart';
import 'package:ice/presentation%20/page/dashborad_page.dart';

class BackInterceptorRouter<T extends IRoutes> extends StatelessWidget {
  final FactoryFunc<T> routes;

  const BackInterceptorRouter({super.key, required this.routes});

  @override
  Widget build(BuildContext context) {
    return UIBackInterceptor(
      canPop: () => !router.canBack<T>(),
      selfHandlePop: () {
        router.back<T>();
      },
      child: RouterScope(routes: routes),
    );
  }
}
