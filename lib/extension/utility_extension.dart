import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/utils/environment.dart';
import 'package:ice/utils/impl/environment_impl.dart';
import 'package:ice/utils/impl/location_impl.dart';
import 'package:ice/utils/location.dart';

extension UtilityExtension on UtilityManager {
  IEnvironment get environment => EnvironmentImpl();

  ILocation get location => LocationImpl();
}
