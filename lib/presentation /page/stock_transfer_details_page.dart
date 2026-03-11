import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/stock_transfer.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/stock_transfer_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';

class StockTransferDetailsPage extends StatelessWidget {
  final TransferStock transfer;

  const StockTransferDetailsPage({super.key, required this.transfer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.stocktransferdetails_text_title)),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                TransferSummaryPanel(transfer: transfer),
              ],
            ),
          ),
          ActionButton(transfer: transfer),
        ],
      ),
    );
  }
}

class TransferSummaryPanel extends StatelessWidget {
  const TransferSummaryPanel({super.key, required this.transfer});

  final TransferStock transfer;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UIText.text(
                text: context.string(Label.stocktransferdetails_text_transfersummary),
                textStyle: context.textStyle.bold.copyWith(fontSize: 14.0),
              ),
            ],
          ),
        ),
        Container(
          color: context.color.surface,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UIText.text(text: transfer.inventory.name),
              UIText.text(text: "${transfer.inventory.unit}x"),
            ],
          ),
        ),
        const SizedBox(
          height: 24.0,
        ),
        if (transfer.toDriver != null)
          Container(
            color: context.color.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                UIText.text(text: context.string(Label.tasktransferdetails_text_transferto)),
                UIText.text(text: transfer.toDriver?.name),
              ],
            ),
          ),
        if (transfer.fromDriver != null)
          Container(
            color: context.color.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                UIText.text(text: context.string(Label.stocktransferdetails_text_transferfrom)),
                UIText.text(text: transfer.fromDriver?.name),
              ],
            ),
          ),
        Container(
          color: context.color.surface,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              UIText.text(text: context.string(Label.stocktransferdetails_text_status)),
              UIText.text(
                text: transfer.status.name,
                textStyle: context.textStyle.bold.copyWith(color: context.color.primary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final TransferStock transfer;

  const ActionButton({super.key, required this.transfer});

  @override
  Widget build(BuildContext context) {
    if (transfer.isPendingAction) {
      return UIBindModel<StockTransferViewModel>(
        child: (model) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            color: context.color.surface,
            child: BottomSafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: UIButton.border(
                      padding: const EdgeInsets.all(16.0),
                      onTap: () async {
                        Result result = await model.rejectTransfer(transfer.id);
                        if (result.isSuccess) {
                          utils.dialog.showDialogWithChild(
                            child: UIDialog.singleButton(
                              message: context.string(result.message),
                              action: context.string(Label.stocktransferdetails_dialog_button_ok),
                              onAction: () {
                                utils.navigation.goNamed(context, name: PageName.stock_transfer_history.name);
                              },
                            ),
                          );
                        }
                      },
                      radius: BorderRadius.circular(50.0),
                      child: UIText.text(
                        text: context.string(Label.stocktransferdetails_dialog_button_reject),
                        textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: CustomButton(
                      name: context.string(Label.stocktransferdetails_dialog_button_accept),
                      onTap: () async {
                        Result result = await model.approveTransfer(transfer.id);
                        if (result.isSuccess) {
                          utils.dialog.showDialogWithChild(
                            child: UIDialog.singleButton(
                              message: context.string(result.message),
                              action: context.string(Label.stocktransferdetails_dialog_button_ok),
                              onAction: () {
                                utils.navigation.goNamed(context, name: PageName.stock_transfer_history.name);
                              },
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    return Container();
  }
}
