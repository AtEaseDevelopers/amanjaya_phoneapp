import 'dart:convert';
import 'dart:io';

import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/enum/status.dart';
import 'package:ice/domain/enum/trip_status.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/driver.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/kelindan.dart';
import 'package:ice/domain/model/lorry.dart';
import 'package:ice/domain/model/order.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/price.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/domain/model/wastage.dart';
import 'package:ice/domain/service/delivery.dart';
import 'package:ice/entity/get_check_trip_entity.dart';
import 'package:ice/entity/get_driver_team_list_entity.dart';
import 'package:ice/entity/get_kelindan_list_entity.dart';
import 'package:ice/entity/get_lorry_list_entity.dart';
import 'package:ice/entity/get_paginate_task_entity.dart';
import 'package:ice/entity/get_task_entity.dart';
import 'package:ice/entity/post_add_do_entity.dart';
import 'package:ice/entity/post_add_invoice_entity.dart';
import 'package:ice/entity/post_add_invoice_payment_entity.dart';
import 'package:ice/entity/post_end_trip_enitty.dart';
import 'package:ice/entity/post_get_product_entity.dart';
import 'package:ice/entity/post_add_return_entity.dart';
import 'package:ice/entity/post_return_pdf_entity.dart';
import 'package:ice/entity/post_start_task_entity.dart';
import 'package:ice/entity/post_start_trip_entity.dart';
import 'package:ice/extension/service_extension.dart';

class DeliveryImpl extends IDelivery {
  @override
  Future<bool> isTripStarted() async {
    GetCheckTripEntity entity = GetCheckTripEntity();
    GetCheckTripResponse response = await entity.execute(null);
    if (response.status == true) {
      return true;
    }
    return false;
  }

  @override
  Future<List<PaymentMethod>> getAvailablePaymentMethod() async {
    return [PaymentMethod.cash, PaymentMethod.credit, PaymentMethod.online, PaymentMethod.ewallet];
  }

  @override
  Future<Trip> getTripDetailsById(String id) async {
    return Trip(
        id: "CE23",
        isTransfer: false,
        company: Company(id: "id", code: "code", name: "at-ease", address: "address", telNo: "telNo", credit: Credit.parse(4), transactions: [], alternativeName: ''),
        status: TripStatus.completed,
        inventoryPrice: [],
        campaignInventory: null,
        specialOffers: []);
  }

  String pendingOrderToJson(DateTime dateTime, Trip trip, List<FocInventory> inventories, PaymentMethod payment, String chequeNo, String remark, Decimal discountAmt, Decimal amount, File? receipt) {
    return jsonEncode({
      "date": dateTime.millisecondsSinceEpoch,
      "customerId": trip.company.id,
      "customerName": trip.company.name,
      "remark": remark,
      // "invoiceNo": payment == PaymentMethod.credit ? "DO${DateTime.now().millisecondsSinceEpoch}" : "INV${DateTime.now().millisecondsSinceEpoch}",
      "invoiceNo": "DOC${DateTime.now().millisecondsSinceEpoch}",
      "chequeNo": chequeNo,
      "paymentMethod": payment.typeId,
      "totalPrice": amount.amount,
      "discountAmt": discountAmt.amount,
      "inventories": inventories
          .map((e) => {
                "id": e.inventory.id,
                "name": e.inventory.name,
                "price": e.inventory.price.amount,
                "quantity": e.inventory.unit.amount,
                "foc": e.isFoc,
              })
          .toList(),
      "receipt": receipt?.path,
    });
  }

  Future<void> clearPendingOrder() async {
    await utils.storage.deleteKey("pending_order");
  }

  Future<void> savePendingOrder(
    DateTime dateTime,
    Trip trip,
    List<FocInventory> inventories,
    PaymentMethod payment,
    String chequeNo,
    String remark,
    Decimal discountAmt,
    Decimal amount,
    File? receipt,
  ) async {
    String store = await utils.storage.readString("pending_order", defaultVal: "");
    if (utils.strings.isNullOrEmpty(store)) {
      store = store += pendingOrderToJson(dateTime, trip, inventories, payment, chequeNo, remark, discountAmt, amount, receipt);
    } else {
      store = store += "###${pendingOrderToJson(dateTime, trip, inventories, payment, chequeNo, remark, discountAmt, amount, receipt)}";
    }
    await utils.storage.saveString("pending_order", store);
  }

  @override
  Future<List<Order>> getListOfPendingOrder() async {
    String store = await utils.storage.readString("pending_order");
    if (utils.strings.isNullOrEmpty(store)) {
      return [];
    }

    List<String> split = store.split("###");

    List<Map<String, dynamic>> map = split.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    File? tryGetFile(Map<String, dynamic> map) {
      try {
        if (map.containsKey("receipt")) {
          String path = map["receipt"];
          if (utils.strings.isNullOrEmpty(path)) return null;
          return File(path);
        }
      } catch (error) {
        return null;
      }
      return null;
    }

    return map
        .map(
          (e) => Order(
            invoiceNo: e["invoiceNo"],
            companyName: e["customerName"],
            customerId: e["customerId"],
            dateTime: DateTime.fromMillisecondsSinceEpoch(e["date"]),
            remark: e["remark"],
            chequeNo: e["chequeNo"],
            totalPrice: Decimal.value(e["totalPrice"]),
            discountAmt: Decimal.value(e["discountAmt"]),
            paymentMethod: PaymentMethodExtension.parse(e["paymentMethod"]),
            inventories: List.from(e["inventories"])
                .map(
                  (e) => FocInventory(
                    inventory: Inventory(
                      id: e["id"],
                      name: e["name"],
                      price: Decimal.value(e["price"]),
                      unit: Decimal.value(e["quantity"]),
                      type: InventoryType.ice,
                    ),
                    isFoc: e["foc"],
                  ),
                )
                .toList(),
            file: tryGetFile(e),
          ),
        )
        .toList();
  }

  @override
  Future<bool> submitPendingOrder() async {
    List<Order> orders = await getListOfPendingOrder();

    if (orders.isEmpty) return true;

    PostAddInvoiceEntity invoiceEntity = PostAddInvoiceEntity();

    for (Order order in orders) {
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
          receipt: order.file,
        ),
      );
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
          offsetAmount: offsetAmount,
          paidAmount: paidAmount,
          receipt: receipt,
        ),
      );
      return Result.success(entity.message ?? "", PaymentResult(receiptNo: response.id?.toString() ?? "", method: payment));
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

  @override
  Future<Result<String>> createReturn(Trip trip, List<Inventory> inventories, PaymentMethod payment, String remark) async {
    try {
      PostAddReturnEntity entity = PostAddReturnEntity();
      List<ReturnDetail> details = inventories
          .map(
            (e) => ReturnDetail(
              productId: e.id,
              quantity: e.unit.amount.toInt(),
              price: e.price,
            ),
          )
          .toList();
      PostAddReturnResponse response = await entity.execute(
        PostAddReturnRequest(
          date: DateTime.now(),
          customerId: trip.company.id,
          paymentMethod: payment,
          remark: remark,
          details: details,
          returnId: null,
          returnNo: null,
        ),
      );
      return Result.success(entity.message ?? "", response.id?.toString());
    } catch (error) {
      utils.httpError.handleError(error);
    }

    return Result.error("", null);
  }

  @override
  Future<Result> endTrip(Decimal cashLeft, Decimal advanceAmt, Decimal publicBank, Decimal hongLeong, List<Wastage> wastage) async {
    GetCheckTripEntity entity = GetCheckTripEntity();
    GetCheckTripResponse response = await entity.execute(null);

    if (response.trip != null) {
      PostEndTripEntity entity = PostEndTripEntity();
      await entity.execute(
        PostEndTripRequest(
          kelindanId: response.trip?.kelindanId?.toString() ?? "",
          lorryId: response.trip?.lorryId?.toString() ?? "",
          driverId: response.trip?.teamId?.toString() ?? "",
          cash: cashLeft,
          advance: advanceAmt,
          publicBank: publicBank,
          hongLeong: hongLeong,
          wastage: wastage,
        ),
      );
      return Result.success(entity.message ?? "", null);
    }

    return Result.error("", null);
  }

  @override
  Future<TripList> getListOfTrip() async {
    List<Trip> returned = [];

    int page = 0;

    bool hasData = true;

    while (hasData) {
      page++;

      try {
        GetPaginateTaskEntity entity = GetPaginateTaskEntity();
        GetPaginateTaskResponse response = await entity.execute(GetPaginateTaskRequest(page: page, size: 50));

        List<Trip> tempList = response.task?.data
                ?.map(
                  (e) => Trip(
                    id: e.id?.toString() ?? "",
                    company: Company(
                      id: e.customer?.id?.toString() ?? "",
                      code: e.customer?.code ?? "",
                      name: e.customer?.company ?? "",
                      alternativeName: e.customer?.chineseName ?? "",
                      address: e.customer?.address ?? "",
                      telNo: e.customer?.phone ?? "",
                      credit: Credit.parse(e.customer?.credit),
                      transactions: [],
                    ),
                    isTransfer: e.based == 0,
                    status: TripStatusExtension.parse(e.status),
                    inventoryPrice: e.customer?.product
                            ?.map(
                              (e) => InventoryPrice(
                                id: e.id?.toString() ?? "",
                                price: Decimal.value(e.price),
                                moq: e.moq?.toInt() ?? 1,
                              ),
                            )
                            .toList() ??
                        [],
                    campaignInventory: e.customer?.activefoc
                        ?.where((e) => e.status == 1)
                        .toList()
                        .map(
                          (foc) => CampaignInventory(
                            productId: foc.productId?.toString() ?? "",
                            achieveQty: foc.quantity?.toInt() ?? 0,
                            productName: e.customer?.product?.where((t) => t.id == foc.productId).firstOrNull?.name ?? "",
                            freeProductId: foc.freeProductId?.toString() ?? "",
                            freeProductQty: foc.freeQuantity?.toInt() ?? 0,
                            freeProductName: e.customer?.product?.where((t) => t.id == foc.freeProductId).firstOrNull?.name ?? "",
                          ),
                        )
                        .toList(),
                    specialOffers: e.customer?.specialOffers
                        ?.map(
                          (offer) => SpecialOffer(
                            target: offer.targetAmount?.toInt() ?? 0,
                            achieved: offer.currentAmount?.toInt() ?? 0,
                            newPrice: Decimal.value(offer.product?.specialPrice),
                            productId: offer.product?.productId?.toString() ?? "",
                            productName: e.customer?.product?.where((t) => t.id == offer.product?.productId).firstOrNull?.name ?? "",
                          ),
                        )
                        .toList(),
                  ),
                )
                .toList() ??
            [];
        if (tempList.isNotEmpty) {
          returned.addAll(tempList);
        }
      } catch (error) {
        hasData = false;
        if (page > 1 && error is BadRequestException) {
        } else {
          rethrow;
        }
      }
    }

    return TripList(trips: returned);

    // GetTaskEntity entity = GetTaskEntity();
    // GetTaskResponse response = await entity.execute(null);
    //
    // return TripList(
    //     trips: response.task
    //             ?.map((e) => Trip(
    //                   id: e.id?.toString() ?? "",
    //                   company: Company(
    //                     id: e.customer?.id?.toString() ?? "",
    //                     code: e.customer?.code ?? "",
    //                     name: e.customer?.company ?? "",
    //                     address: e.customer?.address ?? "",
    //                     telNo: e.customer?.phone ?? "",
    //                     credit: Credit.parse(e.customer?.credit),
    //                     transactions: [],
    //                   ),
    //                   status: TripStatusExtension.parse(e.status),
    //                 ))
    //             .toList() ??
    //         []);
  }

  @override
  Future<String> getReceiptById(String id) async {
    return "";
  }

  @override
  Future<File> getReturnFileById(String id) async {
    PostReturnPdfEntity entity = PostReturnPdfEntity();
    String? pdfUrl = await entity.execute(PostReturnPdfRequest(returnId: id));

    if (utils.strings.isNullOrEmpty(pdfUrl)) {
      throw BadRequestException(message: entity.message);
    }

    File? created = await utils.files.createCachedFile(fileName: "return_$id.pdf");

    if (created == null) throw BadRequestException();

    File? downloaded = await utils.https.downloadFile(url: pdfUrl!, filePath: created.path);

    if (downloaded == null) throw BadRequestException();
    return downloaded;
  }

  @override
  Future<bool> startTrip(String lorryId, String kelindanId, String driverId) async {
    PostStartTripEntity entity = PostStartTripEntity();
    await entity.execute(PostStartTripRequest(kelindanId: kelindanId, lorryId: lorryId, driverId: driverId));
    return true;
  }

  @override
  Future<List<Lorry>> getListOfLorry() async {
    GetLorryListEntity entity = GetLorryListEntity();
    List<GetLorryListResponse> list = await entity.execute(null);

    return list.map((e) => Lorry(id: e.id?.toString() ?? "", lorryName: e.name ?? "")).toList();
  }

  @override
  Future<List<Kelindan>> getListOfKelindan() async {
    GetKelindanListEntity entity = GetKelindanListEntity();
    List<GetKelindanListResponse> list = await entity.execute(null);

    return list.map((e) => Kelindan(id: e.id?.toString() ?? "", name: e.name ?? "")).toList();
  }

  @override
  Future<List<Driver>> getListOfDriver() async {
    GetDriverTeamListEntity entity = GetDriverTeamListEntity();
    List<GetDriverTeamListResponse> list = await entity.execute(null);

    return list.map((e) => Driver(id: e.id?.toString() ?? "", name: e.name ?? "")).toList();
  }

  @override
  Future<List<Inventory>> getListOfInventoryReadyForDelivery(Trip trip, List<Inventory> inventories) async {
    List<Inventory> list = [];

    if (inventories.isEmpty) {
      list = await services.inventory.getListOfInventories();
    } else {
      list = inventories;
    }

    List<Inventory> inventoriesWithPrice = [];

    for (var e in list) {
      List<InventoryPrice> tiers = trip.inventoryPrice.where((f) => f.id.toString() == e.id).toList();
      if (tiers.isNotEmpty) {
        tiers.sort(
          (a, b) {
            int moqCompare = a.moq.compareTo(b.moq);
            if (moqCompare != 0) return moqCompare;
            return a.price.amount.compareTo(b.price.amount);
          },
        );
        InventoryPrice r = tiers.first;
        inventoriesWithPrice.add(
          Inventory(
            id: e.id,
            name: e.name,
            price: r.price,
            unit: e.unit,
            type: e.type,
          ),
        );
      }
    }

    return inventoriesWithPrice;
  }
}
