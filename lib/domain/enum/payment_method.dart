import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/label.dart';

enum PaymentMethod { cash, credit, ewallet, online, cheque }

extension PaymentMethodExtension on PaymentMethod {
  static PaymentMethod parse(String type) {
    Map<String, PaymentMethod> methods = {
      "1": PaymentMethod.cash,
      "2": PaymentMethod.credit,
      "3": PaymentMethod.online,
      "4": PaymentMethod.ewallet,
      "5": PaymentMethod.cheque,
    };
    return methods[type]!;
  }

  bool get hasReceipt => this == PaymentMethod.online || this == PaymentMethod.ewallet;

  String get typeId {
    switch (this) {
      case PaymentMethod.cash:
        return "1";
      case PaymentMethod.credit:
        return "2";
      case PaymentMethod.ewallet:
        return "4";
      case PaymentMethod.online:
        return "3";
      case PaymentMethod.cheque:
        return "5";
    }
  }

  String get name {
    switch (this) {
      case PaymentMethod.cash:
        return utils.translation.string(Label.paymentmethod_text_cash);
      case PaymentMethod.credit:
        return utils.translation.string(Label.paymentmethod_text_credit);
      case PaymentMethod.ewallet:
        return utils.translation.string(Label.paymentmethod_text_ewallet);
      case PaymentMethod.online:
        return utils.translation.string(Label.paymentmethod_text_onlinebanking);
      case PaymentMethod.cheque:
        return utils.translation.string(Label.paymentmethod_text_cheque);
    }
  }

  String get assetPath {
    switch (this) {
      case PaymentMethod.cash:
        return "assets/images/cash.png";
      case PaymentMethod.credit:
        return "assets/images/tag.png";
      case PaymentMethod.ewallet:
        return "assets/images/tng.png";
      case PaymentMethod.online:
        return "assets/images/bankin.png";
      case PaymentMethod.cheque:
        return "assets/images/cheque.png";
    }
  }

  IconData get icon {
    switch (this) {
      case PaymentMethod.cash:
        return Icons.wallet;
      case PaymentMethod.credit:
        return Icons.credit_card;
      case PaymentMethod.ewallet:
        return Icons.wallet;
      case PaymentMethod.online:
        return Icons.book_online;
      case PaymentMethod.cheque:
        return Icons.local_post_office;
    }
  }
}
