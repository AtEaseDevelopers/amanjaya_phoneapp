import 'dart:io';

import 'package:flutter_one/model/decimal.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/company_list.dart';
import 'package:ice/domain/model/delivery_order.dart';
import 'package:ice/domain/model/invoice.dart';
import 'package:ice/domain/model/payment.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';

abstract class ICompany {
  Future<CompanyList> getListOfCompany();

  Future<Company> getCompanyById(String id);

  Future<Result<PaymentResult>> companyPayCredit(Company company, Decimal credit, PaymentMethod paymentMethod, String chequeNo, String remark, {List<String>? selectedInvoices});

  Future<Invoice> getCompanyInvoiceById(String companyId, String invoiceId);

  Future<Payment> getCompanyPaymentById(String companyId, String paymentId);

  Future<DeliveryOrder> getCompanyDeliveryOrderById(String companyId, String orderId);

  Future<List<PaymentMethod>> getAvailablePaymentMethod();

  Future<File> getInvoiceFileById(String id);

  Future<File> getDeliveryOrderFileById(String id);

  Future<File> getPaymentFileById(String id);
}
