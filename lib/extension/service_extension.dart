import 'package:flutter_one/dependency/service_manager.dart';
import 'package:ice/domain/service/authenticate.dart';
import 'package:ice/domain/service/company.dart';
import 'package:ice/domain/service/dashboard.dart';
import 'package:ice/domain/service/delivery.dart';
import 'package:ice/domain/service/inventory.dart';
import 'package:ice/domain/service/language.dart';
import 'package:ice/domain/service/transfer.dart';

extension ServiceExtension on ServiceManager {
  IAuthenticate get authenticate => get();

  IDashboard get dashboard => get();

  IInventory get inventory => get();

  IDelivery get delivery => get();

  ICompany get company => get();

  ITransfer get transfer => get();

  ILanguage get language => get();
}
