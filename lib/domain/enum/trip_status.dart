import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/label.dart';

enum TripStatus {
  newTrip,
  inProgress,
  completed,
  cancelled,
  unknown,
}

extension TripStatusExtension on TripStatus {
  static TripStatus parse(num? status) {
    // if (status == 0) return TripStatus.newTrip;
    if (status == 0 || status == 1) return TripStatus.inProgress;
    if (status == 8) return TripStatus.completed;
    if (status == 9) return TripStatus.cancelled;
    return TripStatus.unknown;
  }

  String get name {
    switch (this) {
      case TripStatus.newTrip:
        return utils.translation.string(Label.tripstatus_text_new);
      case TripStatus.inProgress:
        return utils.translation.string(Label.tripstatus_text_pending);
      case TripStatus.completed:
        return utils.translation.string(Label.tripstatus_text_completed);
      case TripStatus.cancelled:
        return utils.translation.string(Label.tripstatus_text_cancelled);
      case TripStatus.unknown:
        return "";
    }
  }

  Color get color {
    switch (this) {
      case TripStatus.newTrip:
        return Colors.blue;
      case TripStatus.inProgress:
        return Colors.orange;
      case TripStatus.completed:
        return Colors.green;
      case TripStatus.cancelled:
        return Colors.red;
      case TripStatus.unknown:
        return Colors.black;
    }
  }
}
