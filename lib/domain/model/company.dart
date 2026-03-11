import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/enum/status.dart';
import 'package:ice/domain/model/credit.dart';

class Company {
  final String id;
  final String code;
  final String name;
  final String alternativeName;
  final String address;
  final String telNo;
  final Credit credit;
  final List<CompanyTransaction> transactions;

  List<CompanyTransaction> get sortedTransactions {
    return transactions..sort((a, b) => b.date.compareTo(a.date));
  }

  Company({
    required this.id,
    required this.code,
    required this.name,
    required this.alternativeName,
    required this.address,
    required this.telNo,
    required this.credit,
    required this.transactions,
  });
}

class CompanyTransaction {
  final String id;
  final DateTime date;
  final String name;
  final Decimal amount;
  final TransactionType type;
  final String subname;
  final bool isConverted;
  final int? totalQty;
  final int? fulfilledQty;

  bool get isInvoice => type == TransactionType.invoice;

  CompanyTransaction({
    required this.id,
    required this.date,
    required this.name,
    required this.amount,
    required this.type,
    this.isConverted = false,
    this.subname = "",
    this.totalQty,
    this.fulfilledQty,
  });
}

enum TransactionType { invoice, payment, deliveryOrder, unknown }
