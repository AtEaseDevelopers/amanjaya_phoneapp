import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/label.dart';

abstract class TransactionHistory {
  final List<InventoryTransaction> transaction;

  String get title;

  TransactionHistory({required this.transaction});
}

class OpeningTransaction extends TransactionHistory {
  OpeningTransaction({required super.transaction});

  @override
  String get title => utils.translation.string(Label.stocktransaction_text_opening);
}

class StockInTransaction extends TransactionHistory {
  StockInTransaction({required super.transaction});

  @override
  String get title => utils.translation.string(Label.stocktransaction_text_stockin);
}

class StockOutTransaction extends TransactionHistory {
  StockOutTransaction({required super.transaction});

  @override
  String get title => utils.translation.string(Label.stocktransaction_text_stockout);
}

class InvoiceTransaction extends TransactionHistory {
  InvoiceTransaction({required super.transaction});

  @override
  String get title => utils.translation.string(Label.stocktransaction_text_invoice);
}

class TransferTransaction extends TransactionHistory {
  TransferTransaction({required super.transaction});

  @override
  String get title => utils.translation.string(Label.stocktransaction_text_transfer);
}

class InventoryTransaction {
  final String id;
  final String name;
  final Credit quantity;

  InventoryTransaction({required this.id, required this.name, required this.quantity});
}
