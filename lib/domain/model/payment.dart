import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/model/credit.dart';

class Payment {
  final String id;
  final Credit updatedCredit;
  final Decimal paidAmount;
  final Decimal totalAmount;
  final String to;
  final DateTime? issueOn;

  Payment({
    required this.id,
    required this.updatedCredit,
    required this.paidAmount,
    required this.totalAmount,
    required this.to,
    required this.issueOn,
  });
}
