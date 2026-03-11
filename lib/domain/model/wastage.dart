import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/model/inventory.dart';

class Wastage {
  final String id;
  final Inventory inventory;
  final Decimal quantity;

  Wastage({required this.id, required this.inventory, required this.quantity});
}
