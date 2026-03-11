import 'package:flutter_one/model/decimal.dart';

class Credit {
  final bool isNegative;
  final Decimal value;

  Credit({required this.isNegative, required this.value});

  double get amount => isNegative ? value.amount * -1 : value.amount;

  @override
  String toString() {
    return "${isNegative ? "-" : ""}$value";
  }

  factory Credit.parse(num? amount, {int? decimal}) {
    amount = amount ?? 0.0;
    if (amount < 0) {
      return Credit(isNegative: true, value: Decimal.value(amount * -1, decimal: decimal ?? 2));
    }
    return Credit(isNegative: false, value: Decimal.value(amount, decimal: decimal ?? 2));
  }
}
