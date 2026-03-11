import 'package:ice/domain/enum/payment_method.dart';

class PaymentResult {

  final String receiptNo;
  final PaymentMethod method;

  PaymentResult({required this.receiptNo, required this.method});
}