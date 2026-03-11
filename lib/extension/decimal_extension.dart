import 'package:big_decimal/big_decimal.dart';
import 'package:flutter_one/model/decimal.dart';

extension DecimalExtension on Decimal {
  Decimal add(Decimal toAdd) {
    BigDecimal current = BigDecimal.parse(display.replaceAll(",", ""));
    BigDecimal other = BigDecimal.parse(toAdd.display.replaceAll(",", ""));

    return Decimal.value((current + other).toDouble());
  }

  Decimal times(Decimal toTimes) {
    BigDecimal current = BigDecimal.parse(display.replaceAll(",", ""));
    BigDecimal other = BigDecimal.parse(toTimes.display.replaceAll(",", ""));

    return Decimal.value((current * other).toDouble());
  }

  Decimal minus(Decimal toTimes) {
    BigDecimal current = BigDecimal.parse(display.replaceAll(",", ""));
    BigDecimal other = BigDecimal.parse(toTimes.display.replaceAll(",", ""));

    return Decimal.value((current - other).toDouble());
  }


}
