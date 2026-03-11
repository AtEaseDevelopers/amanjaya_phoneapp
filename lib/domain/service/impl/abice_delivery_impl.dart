import 'dart:io';

import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/order.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/domain/service/impl/delivery_impl.dart';
import 'package:ice/entity/post_add_do_entity.dart';
import 'package:ice/entity/post_add_invoice_entity.dart';

class AbiceDeliveryImpl extends DeliveryImpl {

  @override
  Future<bool> submitPendingOrder() async {
    List<Order> orders = await getListOfPendingOrder();

    if (orders.isEmpty) return true;

    PostAddInvoiceEntity invoiceEntity = PostAddInvoiceEntity();

    PostAddDoEntity doEntity = PostAddDoEntity();

    for (Order order in orders) {
      if (order.paymentMethod == PaymentMethod.credit) {
        await doEntity.execute(
          PostAddDoRequest(
            date: order.dateTime,
            customerId: order.customerId,
            remark: order.remark,
            totalPrice: order.totalPrice,
            inventories: order.inventories,
            discountAmt: order.discountAmt,
          ),
        );
      } else {
        await invoiceEntity.execute(
          PostAddInvoiceRequest(
            date: order.dateTime,
            customerId: order.customerId,
            remark: order.remark,
            invoiceId: "",
            invoiceNo: order.invoiceNo,
            chequeNo: order.chequeNo,
            paymentMethod: order.paymentMethod,
            inventories: order.inventories,
            totalPrice: order.totalPrice,
            discountAmt: order.discountAmt,
            offsetAmount: Decimal.value(0),
            paidAmount: Decimal.value(0),
            receipt: null,
          ),
        );
      }
    }

    await clearPendingOrder();

    return true;
  }

  @override
  Future<Result<PaymentResult>> createOrder(
    Trip trip,
    List<FocInventory> inventories,
    PaymentMethod payment,
    String chequeNo,
    String remark,
    Decimal discountAmt,
    Decimal amount,
    Decimal offsetAmount,
    Decimal paidAmount,
    File? receipt,
    int? partialQty,
  ) async {
    DateTime dateTime = DateTime.now();
    try {
      if (payment == PaymentMethod.credit) {
        PostAddDoEntity entity = PostAddDoEntity();
        PostAddDoResponse response = await entity.execute(
          PostAddDoRequest(
            date: dateTime,
            customerId: trip.company.id,
            remark: remark,
            inventories: inventories,
            totalPrice: amount,
            discountAmt: discountAmt,
            partialQty: partialQty,
          ),
        );
        return Result.success(entity.message ?? "", PaymentResult(receiptNo: response.id?.toString() ?? "", method: payment));
      } else {
        PostAddInvoiceEntity entity = PostAddInvoiceEntity();
        PostAddInvoiceResponse response = await entity.execute(
        PostAddInvoiceRequest(
          date: dateTime,
          customerId: trip.company.id,
          remark: remark,
          invoiceId: "",
          invoiceNo: "",
          chequeNo: chequeNo,
          paymentMethod: payment,
          inventories: inventories,
          discountAmt: discountAmt,
          totalPrice: amount,
          offsetAmount: Decimal.value(0),
          paidAmount: Decimal.value(0),
          receipt: receipt
        ),
      );
        return Result.success(entity.message ?? "", PaymentResult(receiptNo: response.id?.toString() ?? "", method: payment));
      }
    } catch (error) {
      if (error is ConnectionTimeoutException || error is NoConnectionException) {
        await savePendingOrder(dateTime, trip, inventories, payment, chequeNo, remark, discountAmt, amount, receipt);
        return Result.pending("", null);
      } else {
        rethrow;
      }
    }

    return Result.error("", null);
  }
}
