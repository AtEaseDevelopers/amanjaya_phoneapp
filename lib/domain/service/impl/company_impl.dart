import 'dart:io';

import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/company_list.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/delivery_order.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/invoice.dart';
import 'package:ice/domain/model/payment.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/service/company.dart';
import 'package:ice/entity/get_customer_detail_entity.dart';
import 'package:ice/entity/get_customer_list_entity.dart';
import 'package:ice/entity/post_add_customer_payment.dart';
import 'package:ice/entity/post_add_invoice_payment_entity.dart';
import 'package:ice/entity/post_delivery_order_pdf_entity.dart';
import 'package:ice/entity/post_get_customer_do_entity.dart';
import 'package:ice/entity/post_get_customer_invoice_entity.dart';
import 'package:ice/entity/post_get_customer_payment_entity.dart';
import 'package:ice/entity/post_invoice_pdf_entity.dart';
import 'package:ice/entity/post_payment_pdf_entity.dart';

class CompanyImpl extends ICompany {
  DateTime _parseTransactionDate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return DateTime.now();
    }
    return utils.dateTime.parse(format: "yyyy-MM-dd HH:mm:ss", dateTime: value) ??
        utils.dateTime.parse(format: "yyyy-MM-dd", dateTime: value) ??
        utils.dateTime.parse(dateTime: value) ??
        DateTime.now();
  }

  @override
  Future<CompanyList> getListOfCompany() async {
    GetCustomerListEntity entity = GetCustomerListEntity();
    List<GetCustomerListResponse> list = await entity.execute(null);

    return CompanyList(
      companies: list
          .map(
            (e) => Company(
              id: e.id?.toString() ?? "",
              code: e.code ?? "",
              name: e.company ?? "",
              alternativeName: e.chineseName ?? "",
              address: e.address ?? "",
              telNo: e.phone ?? "",
              credit: Credit.parse(e.credit),
              transactions: [],
            ),
          )
          .toList(),
    );

    // return [
    //   // Company(id: "CE12", name: "AT-EASE", address: "address", telNo: "telNo", credit: Credit(isNegative: false, value: Decimal.value(302))),
    //   // Company(id: "CE12", name: "AT-EASE", address: "address", telNo: "telNo", credit: Credit(isNegative: false, value: Decimal.value(302))),
    //   // Company(id: "CE12", name: "AT-EASE", address: "address", telNo: "telNo", credit: Credit(isNegative: true, value: Decimal.value(302))),
    // ];
  }

  @override
  Future<Company> getCompanyById(String id) async {
    GetCustomerDetailEntity entity = GetCustomerDetailEntity();
    GetCustomerDetailResponse response = await entity.execute(GetCustomerDetailRequest(customerId: id));

    List<CompanyTransaction> transactions = [];
    for (var e in response.customerdetail ?? []) {
      TransactionType type = e.type == "Invoice"
          ? TransactionType.invoice
          : e.type == "Payment"
              ? TransactionType.payment
              : e.type == "DO"
                  ? TransactionType.deliveryOrder
                  : TransactionType.unknown;

      // Use isConverted directly from the API response for DOs
      bool isConverted = false;
      if (type == TransactionType.deliveryOrder) {
        isConverted = (e.isConverted == 1);
      }

      transactions.add(CompanyTransaction(
        id: e.id?.toString() ?? "",
        date: _parseTransactionDate(e.date),
        name: e.type == "Payment" ? "Payment" : e.name ?? "",
        amount: Decimal.value(e.amount ?? 0),
        type: type,
        isConverted: isConverted,
        subname: e.subname ?? "",
        totalQty: e.total_qty,
        fulfilledQty: e.fulfilled_qty,
      ));
    }

    return Company(
      id: response.id?.toString() ?? "",
      code: response.code ?? "",
      name: response.company ?? "",
      alternativeName: response.chineseName ?? "",
      address: response.address ?? "",
      telNo: response.phone ?? "",
      credit: Credit.parse(0),
      transactions: transactions,
    );
  }

  @override
  Future<Result<PaymentResult>> companyPayCredit(Company company, Decimal credit, PaymentMethod paymentMethod, String chequeNo, String remark, {List<String>? selectedInvoices}) async {
    PostAddInvoicePaymentEntity entity = PostAddInvoicePaymentEntity();
    
    // Extract invoice IDs from selected invoices if provided
    List<String>? invoiceIds;
    if (selectedInvoices != null && selectedInvoices.isNotEmpty) {
      invoiceIds = selectedInvoices.map((invoice) => invoice).toList();
    }
    
    PostAddInvoicePaymentResponse response = await entity.execute(
      PostAddInvoicePaymentRequest(
        date: DateTime.now(),
        remark: remark,
        amount: credit,
        chequeNo: chequeNo,
        customerId: company.id,
        paymentMethod: paymentMethod,
        invoiceIds: invoiceIds, // Pass the selected invoice IDs
      ),
    );
    return Result.success(entity.message ?? "", PaymentResult(receiptNo: response.id?.toString() ?? "", method: paymentMethod));
  }

  @override
  Future<Invoice> getCompanyInvoiceById(String companyId, String invoiceId) async {
    PostGetCustomerInvoiceEntity entity = PostGetCustomerInvoiceEntity();
    PostGetCustomerInvoiceResponse response = await entity.execute(PostGetCustomerInvoiceRequest(customerId: companyId, invoiceId: invoiceId));

    double amount = 0.0;
    response.invoicedetail?.forEach((e) {
      amount = amount + (e.totalprice ?? 0.0);
    });

    return Invoice(
      id: response.id?.toString() ?? "",
      invoiceNo: response.invoiceno ?? "",
      updatedCredit: Credit.parse(response.newcredit),
      paidAmount: Decimal.value(response.invoicepayment?.firstOrNull?.amount),
      totalAmount: Decimal.value(amount),
      to: "${response.customer?.company}\n${response.customer?.address}",
      issueOn: utils.dateTime.parse(format: "dd-MM-yyyy HH:mm:ss", dateTime: response.date),
      inventories: response.invoicedetail
              ?.map(
                (e) => Inventory(
                  id: e.product?.id?.toString() ?? "",
                  name: e.product?.name ?? "",
                  price: Decimal.value(e.price),
                  unit: Decimal.value(e.quantity, decimal: 0),
                  type: InventoryType.ice,
                ),
              )
              .toList() ??
          [],
    );
  }

  @override
  Future<DeliveryOrder> getCompanyDeliveryOrderById(String companyId, String orderId) async {
    PostGetCustomerDoEntity entity = PostGetCustomerDoEntity();
    PostGetCustomerDoResponse response = await entity.execute(PostGetCustomerDoRequest(customerId: companyId, doId: orderId));

    double amount = 0.0;
    response.details?.forEach((e) {
      amount = amount + (e.totalprice ?? 0.0);
    });

    return DeliveryOrder(
      id: response.id?.toString() ?? "",
      doNo: response.doNo ?? "",
      updatedCredit: Credit.parse(response.newcredit),
      paidAmount: Decimal.value(0),
      totalAmount: Decimal.value(amount),
      to: "${response.customer?.company}\n${response.customer?.address}",
      issueOn: utils.dateTime.parse(format: "dd-MM-yyyy HH:mm:ss", dateTime: response.date),
      isConverted: response.isConverted != null && response.isConverted == 1,
      totalQty: response.totalQty ?? 0,
      fulfilledQty: response.fulfilledQty ?? 0, // unknown at detail level; rely on customer detail list for summary if needed
      inventories: response.details
              ?.map(
                (e) => Inventory(
                  id: e.product?.id?.toString() ?? "",
                  name: e.product?.name ?? "",
                  price: Decimal.value(e.price),
                  unit: Decimal.value(e.quantity, decimal: 0),
                  type: InventoryType.ice,
                ),
              )
              .toList() ??
          [],
    );
  }

  @override
  Future<Payment> getCompanyPaymentById(String companyId, String paymentId) async {
    PostGetCustomerPaymentEntity entity = PostGetCustomerPaymentEntity();
    PostGetCustomerPaymentResponse response = await entity.execute(PostGetCustomerPaymentRequest(customerId: companyId, paymentId: paymentId));

    return Payment(
      id: response.id?.toString() ?? "",
      updatedCredit: Credit.parse(response.newcredit),
      paidAmount: Decimal.value(response.amount),
      totalAmount: Decimal.value(0),
      to: "${response.customer?.company}\n${response.customer?.address}",
      issueOn: utils.dateTime.parse(dateTime: response.updatedAt),
    );
  }

  @override
  Future<List<PaymentMethod>> getAvailablePaymentMethod() async {
    return [PaymentMethod.cash, PaymentMethod.credit, PaymentMethod.online, PaymentMethod.ewallet];
  }

  @override
  Future<File> getInvoiceFileById(String id) async {
    PostInvoicePdfEntity entity = PostInvoicePdfEntity();
    String? pdfUrl = await entity.execute(PostInvoicePdfRequest(invoiceId: id));

    if (utils.strings.isNullOrEmpty(pdfUrl)) {
      throw BadRequestException(message: entity.message);
    }

    File? created = await utils.files.createCachedFile(fileName: "invoice_$id.pdf");

    if (created == null) throw BadRequestException();

    File? downloaded = await utils.https.downloadFile(url: pdfUrl!, filePath: created.path);

    if (downloaded == null) throw BadRequestException();
    return downloaded;
  }

  @override
  Future<File> getDeliveryOrderFileById(String id) async {
    PostDeliveryOrderPdfEntity entity = PostDeliveryOrderPdfEntity();
    String? pdfUrl = await entity.execute(PostDeliveryOrderPdfRequest(doId: id));

    if (utils.strings.isNullOrEmpty(pdfUrl)) {
      throw BadRequestException(message: entity.message);
    }

    File? created = await utils.files.createCachedFile(fileName: "do_$id.pdf");

    if (created == null) throw BadRequestException();

    File? downloaded = await utils.https.downloadFile(url: pdfUrl!, filePath: created.path);

    if (downloaded == null) throw BadRequestException();
    return downloaded;
  }

  @override
  Future<File> getPaymentFileById(String id) async {
    PostPaymentPdfEntity entity = PostPaymentPdfEntity();
    String? pdfUrl = await entity.execute(PostPaymentPdfRequest(paymentId: id));

    if (utils.strings.isNullOrEmpty(pdfUrl)) {
      throw BadRequestException(message: entity.message);
    }

    File? created = await utils.files.createCachedFile(fileName: "payment_$id.pdf");

    if (created == null) throw BadRequestException();

    File? downloaded = await utils.https.downloadFile(url: pdfUrl!, filePath: created.path);

    if (downloaded == null) throw BadRequestException();
    return downloaded;
  }
}
