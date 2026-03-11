import 'dart:io';

import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/inventory.dart';

class Order {
  final String invoiceNo;
  final String customerId;
  final String companyName;
  final DateTime dateTime;
  final String remark;
  final String chequeNo;
  final Decimal discountAmt;
  final Decimal totalPrice;
  final PaymentMethod paymentMethod;
  final List<FocInventory> inventories;
  final File? file;

  Order({
    required this.invoiceNo,
    required this.customerId,
    required this.companyName,
    required this.dateTime,
    required this.remark,
    required this.chequeNo,
    required this.discountAmt,
    required this.totalPrice,
    required this.paymentMethod,
    required this.inventories,
    required this.file,
  });
}
