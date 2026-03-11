import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/pending_logo.dart';
import 'package:ice/presentation%20/widget/success_logo.dart';

class StockTransferAcknowledgementPage extends StatelessWidget {
  const StockTransferAcknowledgementPage({super.key, required this.result});

  final Result result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(hasBack: false, title: context.string(Label.stocktransferack_text_title)),
          Expanded(
            child: Column(
              children: [
                SuccessLogo(),
                const SizedBox(height: 24.0),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: UIText.text(
                    text: result.message,
                    textAlign: TextAlign.center,
                  ),
                ),
                const Spacer(),
                ActionButton(),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      color: context.color.surface,
      child: BottomSafeArea(
        child: Row(
          children: [
            Expanded(
              child: CustomButton(
                name: context.string(Label.stocktransferack_button_done),
                onTap: () {
                  utils.navigation.goNamed(context, name: PageName.stock_transfer_history.name);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
