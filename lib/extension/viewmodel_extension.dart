import 'package:flutter_one/dependency/viewmodel_manager.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';
import 'package:ice/viewmodel/inventory_viewmodel.dart';
import 'package:ice/viewmodel/statistic_viewmodel.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';

extension ViewmodelExtension on ViewModelManager {
  CreditNoteViewModel get creditNote => get();

  InventoryViewModel get inventory => get();

  StatisticViewModel get statistic => get();

  TripViewModel get trip => get();
}
