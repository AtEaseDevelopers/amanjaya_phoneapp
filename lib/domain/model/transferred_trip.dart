import 'package:ice/domain/model/driver.dart';
import 'package:ice/domain/model/trip.dart';

class TransferredTrip {
  final String id;
  final Trip trip;
  final Driver toDriver;
  final DateTime? date;

  TransferredTrip({required this.id, required this.trip, required this.toDriver, required this.date});
}
