
import 'package:flutter_one/model/decimal.dart';

class InventoryPrice {

  final String id;
  final Decimal price;
  final int moq;

  InventoryPrice({required this.id, required this.price, this.moq = 1});

}
