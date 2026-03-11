import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/transferred_trip.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';

class TaskTransferDetailsPage extends StatelessWidget {
  final TransferredTrip transferredTrip;

  const TaskTransferDetailsPage({super.key, required this.transferredTrip});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.tasktransferdetails_text_title)),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                LabelValuePanel(label: context.string(Label.tasktransferdetails_text_tasktransfer), value: transferredTrip.trip.company.name),
                LabelValuePanel(label: context.string(Label.tasktransferdetails_text_transferto), value: transferredTrip.toDriver.name),
                LabelValuePanel(label: context.string(Label.tasktransferdetails_text_date), value: utils.dateTime.format(format: "dd-MM-yyyy", dateTime: transferredTrip.date) ?? ""),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LabelValuePanel extends StatelessWidget {
  final String label;
  final String value;

  const LabelValuePanel({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: context.color.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText.text(text: label),
          const SizedBox(width: 16.0),
          Expanded(child: UIText.text(text: value, textAlign: TextAlign.end,)),
        ],
      ),
    );
  }
}
