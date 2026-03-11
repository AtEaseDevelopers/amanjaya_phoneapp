import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/delivery_order.dart';
import 'package:ice/entity/convert_do_entity.dart';
import 'package:ice/domain/service/impl/company_impl.dart';

class ConvertDoViewModel extends ChangeNotifier {
  final Company company;
  ConvertDoViewModel(this.company) {
    fetchUnsyncedDOs();
    fetchPaymentMethods();
  }
  List<DeliveryOrder> dos = [];
  Map<String, bool> selected = {};
  bool isLoading = false;
  bool isConverting = false;
  bool isPaymentMethodLoading = false;
  List<PaymentMethod> paymentMethods = [];
  Future<void>? _paymentMethodLoader;

  bool get canConvert => selected.values.any((v) => v);

  Future<void> fetchUnsyncedDOs() async {
    isLoading = true;
    notifyListeners();
    final companyImpl = CompanyImpl();
    final companyData = await companyImpl.getCompanyById(company.id);
    final unsortedDos = companyData.transactions
        .where((t) =>
            t is CompanyTransaction &&
            t.type == TransactionType.deliveryOrder &&
            !t.isConverted)
        .map((t) => t as CompanyTransaction)
        .map((t) => DeliveryOrder(
              id: t.id,
              doNo: t.name,
              updatedCredit: Credit(isNegative: false, value: Decimal.value(0)),
              paidAmount: Decimal.value(0),
              totalAmount: t.amount,
              to: '',
              issueOn: t.date,
              inventories: [],
              isConverted: false,
            ))
        .toList();

    // Sort in descending order by issue date (latest first)
    dos = List.from(unsortedDos)
      ..sort((a, b) {
        final dateA = a.issueOn ?? DateTime(1900);
        final dateB = b.issueOn ?? DateTime(1900);
        return dateB.compareTo(dateA); // Descending order
      });
    selected = {for (var d in dos) d.id: false};
    isLoading = false;
    notifyListeners();
  }

  void toggleSelection(String id, bool value) {
    selected[id] = value;
    notifyListeners();
  }

  Future<void> fetchPaymentMethods() {
    if (paymentMethods.isNotEmpty) {
      return Future.value();
    }
    if (_paymentMethodLoader != null) {
      return _paymentMethodLoader!;
    }

    isPaymentMethodLoading = true;
    notifyListeners();

    _paymentMethodLoader = () async {
      try {
        final companyImpl = CompanyImpl();
        paymentMethods = await companyImpl.getAvailablePaymentMethod();
      } finally {
        isPaymentMethodLoading = false;
        notifyListeners();
        _paymentMethodLoader = null;
      }
    }();

    return _paymentMethodLoader!;
  }

  Future<String?> convertSelectedDOs(
      BuildContext context, PaymentMethod paymentMethod) async {
    isConverting = true;
    notifyListeners();
    final selectedIds =
        selected.entries.where((e) => e.value).map((e) => e.key).toList();
    try {
      final entity = ConvertDoEntity();
      await entity.execute(
          ConvertDoRequest(doIds: selectedIds, paymentMethod: paymentMethod));
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('DOs converted successfully.')));
      Navigator.of(context).pop(); // pop ConvertDoPage
      Navigator.of(context).pop(); // pop back to CustomerCreditInfoPage
      isConverting = false;
      notifyListeners();
      return null; // success
    } catch (e) {
      String errorMsg = 'Failed to convert DOs.';
      // Try to extract the API message if possible
      try {
        // If the exception has a message property and it's JSON, parse it
        final message = (e as dynamic).message;
        if (message != null) {
          final Map<String, dynamic> json = jsonDecode(message);
          if (json['message'] != null) {
            errorMsg = json['message']; // Use the full message, do not split
          }
        }
      } catch (_) {
        // fallback: try to extract from exception string
        final str = e.toString();
        final match = RegExp(r'message[":\s]+([^\"]+)').firstMatch(str);
        if (match != null) {
          errorMsg = match.group(1)!;
        }
      }
      isConverting = false;
      notifyListeners();
      return errorMsg;
    }
  }
}
