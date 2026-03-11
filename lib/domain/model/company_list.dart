import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/credit.dart';

class CompanyList {
  final List<Company> companies;

  Credit get totalCredit {
    double amount = 0.0;

    for (var e in companies) {
      if (e.credit.isNegative) {
        amount = amount - e.credit.value.amount;
      } else {
        amount = amount + e.credit.value.amount;
      }
    }

    return Credit.parse(amount);
  }

  CompanyList({required this.companies});
}
