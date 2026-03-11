import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:ice/domain/model/statistic.dart';
import 'package:ice/domain/model/trip_summary.dart';
import 'package:ice/extension/service_extension.dart';

class StatisticProvider extends StatelessWidget {
  const StatisticProvider({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return UIProvider<StatisticViewModel>(
      onBindReady: (model) {
        model.getTripSummary();
      },
      child: (model) {
        return child;
      },
    );
  }
}

class StatisticScope extends StatelessWidget {
  const StatisticScope({
    super.key,
    this.onBindReady,
    required this.child,
  });

  final Function(StatisticViewModel)? onBindReady;
  final Widget Function(StatisticViewModel) child;

  @override
  Widget build(BuildContext context) {
    return UIProvider<StatisticViewModel>(
      onBindReady: onBindReady,
      child: (model) {
        return child(model);
      },
    );
  }
}

class StatisticViewModel extends ViewModel {

  final PersistentViewState<TripSummary> tripSummary = PersistentViewState();

  StatisticViewModel() {
    tripSummary.setup(
      fetchData: () => services.dashboard.getTripSummary(),
    );
  }

  Future<void> getTripSummary() async {
    await tripSummary.getData();
  }

  Future<void> refreshTripSummary() async {
    await tripSummary.refresh();
  }

  Future<void> clearCache() async {
    tripSummary.onEmpty();
  }
}
