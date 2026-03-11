import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/stock_transfer_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';

class StockTransferConfirmationPage extends StatelessWidget {
  const StockTransferConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.stocktransferreview_text_title)),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                TransferSummaryPanel(),
                const SizedBox(height: 16.0),
                TransferToPanel(),
              ],
            ),
          ),
          ActionButton(),
        ],
      ),
    );
  }
}

class TransferSummaryPanel extends StatelessWidget {
  const TransferSummaryPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<StockTransferViewModel>(
      child: (model) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  UIText.text(
                    text: context.string(Label.stocktransferreview_text_transfersummary),
                    textStyle: context.textStyle.bold.copyWith(fontSize: 14.0),
                  ),
                  UIButton.transparent(
                    onTap: () {
                      utils.navigation.back(context);
                    },
                    child: UIText.text(
                      text: context.string(Label.stocktransferreview_button_edit),
                      textStyle: context.textStyle.bold.copyWith(fontSize: 14.0, color: context.color.primary),
                    ),
                  )
                ],
              ),
            ),
            Column(
              children: model.inventoryController.selectedInventories.keys
                  .map(
                    (e) => Container(
                      color: context.color.surface,
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          UIText.text(text: e.name),
                          UIText.text(text: "${model.inventoryController.selectedInventories[e]}x"),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
            Container(
              color: context.color.surface,
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  UIText.text(text: context.string(Label.stocktransferreview_text_total)),
                  UIText.text(text: "${model.inventoryController.totalItems}"),
                ],
              ),
            )
          ],
        );
      },
    );
  }
}

class TransferToPanel extends StatelessWidget {
  const TransferToPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<StockTransferViewModel>(
      child: (model) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              color: context.color.surface,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  UIText.text(
                    text: context.string(Label.stocktransferreview_text_transferto),
                  ),
                  UIText.text(
                    text: model.selectedDriver.data?.name,
                    textStyle: context.textStyle.bold.copyWith(fontSize: 16.0, color: context.color.primary),
                  )
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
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
                    onTap: () {
                      utils.navigation.back(context);
                    },
                    radius: BorderRadius.circular(50.0),
                    child: UIText.text(
                      text: context.string(Label.stocktransferreview_button_cancel),
                      textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: CustomButton(
                    name: context.string(Label.stocktransferreview_button_confirm),
                    onTap: () async {
                      Result result = await model.submitStockTransfer();
                      if (result.isSuccess) {
                        utils.navigation.goNamed(context, name: PageName.stock_transfer_acknowledgement.name, arguments: result);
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
}
