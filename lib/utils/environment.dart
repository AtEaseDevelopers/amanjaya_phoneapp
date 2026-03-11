import 'package:ice/domain/enum/app_type.dart';

abstract class IEnvironment {
  String get baseUrl;

  AppType get currentApp;

  // bool get isAbIce;
  //
  // bool get isIce;

  bool isOneOfTheApp(List<AppType> apps);
}
