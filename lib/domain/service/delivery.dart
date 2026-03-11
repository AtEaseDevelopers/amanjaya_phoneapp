import 'dart:io';

import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/driver.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/kelindan.dart';
import 'package:ice/domain/model/lorry.dart';
import 'package:ice/domain/model/order.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/domain/model/wastage.dart';

abstract class IDelivery {
  Future<bool> isTripStarted();

  Future<List<PaymentMethod>> getAvailablePaymentMethod();

  Future<Trip> getTripDetailsById(String id);

  Future<bool> startTrip(String lorryId, String kelindanId, String driverId);

  Future<Result> endTrip(Decimal cashLeft, Decimal advanceAmt, Decimal publicBank, Decimal hongLeong, List<Wastage> wastage);

  Future<TripList> getListOfTrip();

  Future<Result<PaymentResult>> createOrder(
    Trip trip,
    List<FocInventory> inventories,
    PaymentMethod payment,
    String chequeNo,
    String remark,
    Decimal discountAmt,
    Decimal amount,
    Decimal offsetAmount,
    Decimal paidAmount,
    File? receipt,
    int? partialQty,
  );

  Future<Result<String>> createReturn(Trip trip, List<Inventory> inventories, PaymentMethod payment, String remark);

  Future<bool> submitPendingOrder();

  Future<String> getReceiptById(String id);

  Future<File> getReturnFileById(String id);

  Future<List<Lorry>> getListOfLorry();

  Future<List<Kelindan>> getListOfKelindan();

  Future<List<Driver>> getListOfDriver();

  Future<List<Inventory>> getListOfInventoryReadyForDelivery(Trip trip, List<Inventory> inventories);

  Future<List<Order>> getListOfPendingOrder();
}
