import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/success_logo.dart';

class SelfAssignStockSuccessPage extends StatelessWidget {
  const SelfAssignStockSuccessPage({super.key, required this.result});

  final Result<String> result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(hasBack: false, title: "Self Assign Stock"),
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
      child: Row(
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
    );
  }
}
