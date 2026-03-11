
import 'package:flutter/material.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/enum/trip_status.dart';
import 'package:ice/label.dart';

class StatusIndicator extends StatelessWidget {
  const StatusIndicator({super.key, required this.status});

  final TripStatus status;

  @override
  Widget build(BuildContext context) {
    if (status == TripStatus.newTrip) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 4.0),
        decoration: BoxDecoration(
          color: Colors.blue.withAlpha(10),
          border: Border.all(color: Colors.blue),
        ),
        child: UIText.text(
          text: context.string(Label.status_text_new),
          textStyle: context.textStyle.bold.copyWith(fontSize: 10.0, color: Colors.blue),
        ),
      );
    }
    if (status == TripStatus.inProgress) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 4.0),
        decoration: BoxDecoration(
          color: Colors.orange.withAlpha(10),
          border: Border.all(color: Colors.orange),
        ),
        child: UIText.text(
          text: context.string(Label.status_text_pending),
          textStyle: context.textStyle.bold.copyWith(fontSize: 10.0, color: Colors.orange),
        ),
      );
    }
    if (status == TripStatus.completed) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 4.0),
        decoration: BoxDecoration(
          color: Colors.green.withAlpha(10),
          border: Border.all(color: Colors.green),
        ),
        child: UIText.text(
          text: context.string(Label.status_text_completed),
          textStyle: context.textStyle.bold.copyWith(fontSize: 10.0, color: Colors.green),
        ),
      );
    }
    if (status == TripStatus.cancelled) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 4.0),
        decoration: BoxDecoration(
          color: Colors.red.withAlpha(10),
          border: Border.all(color: Colors.red),
        ),
        child: UIText.text(
          text: context.string(Label.status_text_cancelled),
          textStyle: context.textStyle.bold.copyWith(fontSize: 10.0, color: Colors.red),
        ),
      );
    }
    return Container();
  }
}
