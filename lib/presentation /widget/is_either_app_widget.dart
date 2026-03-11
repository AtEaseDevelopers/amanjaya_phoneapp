import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/extension/utility_extension.dart';

class IsEitherAppWidget extends StatelessWidget {
  const IsEitherAppWidget({super.key, required this.isOneOfTheApp, required this.yes, required this.no});

  final List<AppType> isOneOfTheApp;
  final Widget Function() yes;
  final Widget Function() no;

  @override
  Widget build(BuildContext context) {
    if (utils.environment.isOneOfTheApp(isOneOfTheApp)) {
      return yes();
    } else {
      return no();
    }
  }
}
