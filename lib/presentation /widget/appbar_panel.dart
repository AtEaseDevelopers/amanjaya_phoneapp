import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';

class AppBarPanel extends StatelessWidget {
  const AppBarPanel({super.key, this.hasBack = true, required this.title, this.action});

  final bool hasBack;
  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Row(
        children: [
          hasBack
              ? BackButton()
              : Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Icon(
                    Icons.arrow_back_outlined,
                    color: Colors.transparent,
                  ),
                ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: hasBack ? 0.0 : 16.0),
                  child: UIText.text(
                    text: title,
                    textStyle: context.textStyle.regular.copyWith(fontSize: 18.0),
                  ),
                ),
              ],
            ),
          ),
          action != null
              ? action!
              : Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Icon(
                    Icons.arrow_back_outlined,
                    color: Colors.transparent,
                  ),
                ),
        ],
      ),
    );
  }
}

class BackButton extends StatelessWidget {
  const BackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UIButton.plain(
      padding: const EdgeInsets.all(16.0),
      onTap: () {
        if (utils.navigation.canBack(context)) {
          utils.navigation.back(context);
        } else {
          router.back();
        }
      },
      child: Icon(Icons.arrow_back_outlined),
    );
  }
}
