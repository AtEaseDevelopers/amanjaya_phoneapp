import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/pending_logo.dart';
import 'package:ice/presentation%20/widget/success_logo.dart';

class OrderPendingPage extends StatelessWidget {
  const OrderPendingPage({super.key, required this.result});

  final Result result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(hasBack: false, title: "Order Acknowledgement"),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      PendingLogo(),
                      const SizedBox(height: 24.0),
                      UIText.text(
                        text: "You are currently offline, added task to pending submission list",
                        textAlign: TextAlign.center,
                      ),
                    ],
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: UIButton.border(
                padding: const EdgeInsets.all(16.0),
                onTap: () {
                  router.goNamed(name: PageName.dashboard.name);
                },
                radius: BorderRadius.circular(50.0),
                child: UIText.text(
                  text: "Close",
                  textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
