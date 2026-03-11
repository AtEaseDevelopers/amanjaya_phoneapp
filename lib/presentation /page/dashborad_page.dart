import 'package:back_button_interceptor/back_button_interceptor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/data_state_presenter.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/grid_layout.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/account.dart';
import 'package:ice/domain/model/statistic.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/Inventory_screen.dart';
import 'package:ice/presentation%20/page/delivery_screen.dart';
import 'package:ice/presentation%20/page/home_screen.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/connectiity_widget.dart';
import 'package:ice/presentation%20/widget/location_updater.dart';
import 'package:ice/presentation%20/widget/success_logo.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';
import 'package:ice/viewmodel/inventory_viewmodel.dart';
import 'package:ice/viewmodel/statistic_viewmodel.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';
import 'package:go_router/go_router.dart';

class UIBackInterceptor extends StatefulWidget {
  const UIBackInterceptor({
    super.key,
    required this.canPop,
    required this.selfHandlePop,
    required this.child,
  });

  final bool Function() canPop;
  final Function selfHandlePop;

  final Widget child;

  @override
  State<UIBackInterceptor> createState() => _UIBackInterceptorState();
}

class _UIBackInterceptorState extends State<UIBackInterceptor> {
  @override
  void initState() {
    super.initState();
    BackButtonInterceptor.add(handlePop, context: context);
  }

  @override
  void dispose() {
    BackButtonInterceptor.remove(handlePop);
    super.dispose();
  }

  bool handlePop(bool stopDefaultButtonEvent, RouteInfo info) {
    bool canPop = widget.canPop();

    if (info.ifRouteChanged(context)) return false;

    if (canPop) {
      return false;
    } else {
      widget.selfHandlePop();
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with SingleTickerProviderStateMixin {
  late TabController tabCtrl;

  @override
  void initState() {
    tabCtrl = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return UIBackInterceptor(
      canPop: () => tabCtrl.index == 0,
      selfHandlePop: () {
        tabCtrl.animateTo(0);
      },
      child: ConnectivityWidget(
        child: LocationUpdater(
          child: StatisticProvider(
            child: InventoryProvider(
              child: CreditNoteProvider(
                child: TripProvider(
                  child: Scaffold(
                    body: Column(
                      children: [
                        Expanded(
                          child: TabBarView(
                            controller: tabCtrl,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              HomeScreen(),
                              DeliverScreen(),
                              InventoryScreen(),
                            ],
                          ),
                        ),
                        Container(
                          color: context.color.surface,
                          child: BottomSafeArea(
                            child: TabBar(
                              dividerHeight: 0.0,
                              controller: tabCtrl,
                              tabs: [
                                Tab(
                                  text: context.string(Label.dashboard_tab_text_home),
                                  icon: Icon(Icons.home_filled),
                                ),
                                Tab(
                                  text: context.string(Label.dashboard_tab_text_deliver),
                                  icon: Icon(Icons.delivery_dining),
                                ),
                                Tab(
                                  text: context.string(Label.dashboard_tab_text_inventory),
                                  icon: Icon(Icons.inventory_outlined),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
