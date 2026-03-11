import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/statistic.dart';
import 'package:ice/domain/model/trip_summary.dart';

abstract class IDashboard {
  Future<List<Statistic>> getListOfStatistic();

  Future<TripSummary> getTripSummary();

  Future<Credit> getTotalCreditNote();
}
