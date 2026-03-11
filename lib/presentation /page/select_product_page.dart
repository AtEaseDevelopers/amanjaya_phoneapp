import 'dart:io';

import 'package:big_decimal/big_decimal.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/dependency/viewmodel_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/model/decimal2.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/themes/image.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/grid_layout.dart';
import 'package:flutter_one/ui/widget/image_view.dart';
import 'package:flutter_one/ui/widget/progress_bar.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:flutter_one/ui/widget/view_ready.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/price.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/extension/decimal_extension.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:ice/extension/viewmodel_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/Inventory_screen.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/presentation%20/widget/ice_cube_icon.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';
import 'package:flutter_one/ui/widget/view_resume.dart';

class SelectProductPage extends StatelessWidget {
  const SelectProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.neworder_text_title)),
          Expanded(child: InventorySection()),
          BasketButton(),
        ],
      ),
    );
  }
}

class InventorySection extends StatelessWidget {
  const InventorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<NewOrderViewModel>(
      onBindReady: (model) async {
        List<InventoryType> types = await model.getInventories();
        if (types.isNotEmpty) {
          InventoryType? iceType =
              types.where((e) => e == InventoryType.ice).firstOrNull;
          if (iceType == null) {
            model.selectInventoryType(types.first);
          } else {
            model.selectInventoryType(iceType);
          }
        }
      },
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.inventories,
          onEmpty: (state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                EmptyBoxLogo(),
              ],
            );
          },
          onData: (list) {
            return ViewStatePresenter.noWrap(
              viewState: model.selectedInventoryType,
              onData: (type) {
                return Column(
                  children: [
                    CategoryFilterPanel(
                      selectedType: type,
                      types: model.inventoryTypes.data ?? [],
                      onSelect: (type) {
                        model.selectInventoryType(type);
                      },
                    ),
                    const SizedBox(height: 12.0),
                    CampaignInfoPanel(
                        campaigns: model.trip.campaignInventory ?? []),
                    // SpecialOfferPanel(specialOffers: model.trip.specialOffers ?? []),
                    Expanded(
                      child: InventoryControllablePanel(
                        controller: model.inventoryController,
                        showPrice: true,
                        isControllable: true,
                        campaignInventory: model.trip.campaignInventory,
                        specialOffer: model.trip.specialOffers,
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}

class CampaignInfoPanel extends StatelessWidget {
  final List<CampaignInventory> campaigns;

  const CampaignInfoPanel({super.key, required this.campaigns});

  @override
  Widget build(BuildContext context) {
    if (campaigns.isEmpty) return Container();

    return Column(
      children: [
        ...campaigns.map(
          (e) => Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: context.color.surface,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.campaign, size: 24.0),
                    const SizedBox(width: 12.0),
                    Expanded(
                      child: UIText.text(
                        text: context
                            .string(Label.neworder_text_campaignfreegift, [
                          e.achieveQty.toString(),
                          e.productName,
                          e.freeProductQty.toString(),
                          e.freeProductName
                        ]),
                        textStyle: context.textStyle.regular,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12.0),
            ],
          ),
        ),
      ],
    );
  }
}

class CategoryFilterPanel extends StatelessWidget {
  const CategoryFilterPanel(
      {super.key,
      required this.selectedType,
      required this.types,
      required this.onSelect});

  final InventoryType selectedType;
  final List<InventoryType> types;
  final Function(InventoryType) onSelect;

  @override
  Widget build(BuildContext context) {
    if (types.length <= 1) return Container();
    return UIButton.transparent(
      padding: EdgeInsets.zero,
      onTap: () {
        utils.dialog.showBottomSheetWithChild(
          canDismiss: true,
          child: InventoryTypeDialog(
            types: types,
            onSelectType: (type) {
              onSelect(type);
            },
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16.0),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6.0),
          border: Border.all(color: context.color.border),
          color: context.color.surface,
        ),
        child: Row(
          children: [
            UIImageView.asset(
                assetPath: selectedType.imgPath, width: 36.0, height: 36.0),
            const SizedBox(width: 12.0),
            UIText.text(
              text: selectedType.name,
              textStyle: context.textStyle.bold.copyWith(fontSize: 18.0),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_drop_down_circle_outlined,
              color: context.color.border,
            )
          ],
        ),
      ),
    );
  }
}

class InventoryTypeDialog extends StatelessWidget {
  const InventoryTypeDialog(
      {super.key, required this.types, required this.onSelectType});

  final List<InventoryType> types;
  final Function(InventoryType) onSelectType;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        UIGridLayout(
          column: 2,
          spacing: 16.0,
          runSpacing: 16.0,
          children: types
              .map(
                (e) => UIButton.transparent(
                  padding: EdgeInsets.zero,
                  onTap: () {
                    onSelectType(e);
                    utils.navigation.back(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: context.color.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12.0),
                        topRight: Radius.circular(12.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        e.logo,
                        const SizedBox(height: 4.0),
                        UIText.text(text: e.name),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class BasketButton extends StatelessWidget {
  const BasketButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<NewOrderViewModel>(
      child: (model) {
        return UIProvider<InventoryController>(
          viewModel: model.inventoryController,
          child: (model) {
            return UIConsumer<InventoryController>(
              builder: (context, model) {
                return Container(
                  margin: const EdgeInsets.all(24.0),
                  child: UIButton.solid(
                    radius: BorderRadius.circular(50.0),
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        UIText.text(
                          text: context.string(Label.neworder_button_basket,
                              [model.totalItems.toString()]),
                          textStyle: context.textStyle.bold
                              .copyWith(color: context.color.onPrimary),
                        ),
                        UIText.text(
                          text: "RM ${model.totalPrice}",
                          textStyle: context.textStyle.bold
                              .copyWith(color: context.color.onPrimary),
                        ),
                      ],
                    ),
                    onTap: () {
                      if (model.totalItems == 0) {
                        utils.dialog.showDialogWithChild(
                          child: UIDialog.singleButton(
                            message: context.string(
                                Label.neworder_emptycart_dialog_description),
                            action: context
                                .string(Label.neworder_emptycart_dialog_ok),
                          ),
                        );
                        return;
                      }
                      utils.navigation.pushNamed(context,
                          name: PageName.order_confirmation.name);
                    },
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

class NewOrderViewModel extends ViewModel {
  final ViewState<List<Inventory>> inventories = ViewState();
  final ViewState<List<PaymentMethod>> paymentMethods = ViewState();
  final ViewState<PaymentMethod> selectedPaymentMethod = ViewState();
  final TextEditingController chequeCtrl = TextEditingController();
  final TextEditingController remarkCtrl = TextEditingController();
  final CurrencyTextEditingController discountCtrl =
      CurrencyTextEditingController(Decimal.value(0));
  final CurrencyTextEditingController creditOffsetCtrl =
      CurrencyTextEditingController(Decimal.value(0));
  final CurrencyTextEditingController paidAmountCtrl =
      CurrencyTextEditingController(Decimal.value(0));

  final ViewState<InventoryType> selectedInventoryType = ViewState();
  final ViewState<List<InventoryType>> inventoryTypes = ViewState();
  final ViewState<File> receiptFile = ViewState();

  final InventoryController inventoryController = InventoryController();

  Map<Inventory, Decimal> freeOfChargeInventories = {};

  int? partialQty;

  final Trip trip;

  bool _isNormalizing = false;
  bool _useCreditForTrip = false;

  NewOrderViewModel({required this.trip}) {
    inventoryController.priceResolver = _resolveMoqPrice;
    creditOffsetCtrl.controller.addListener(_handleCreditOffsetChanged);
    paidAmountCtrl.controller.addListener(_handlePaidAmountChanged);
  }

  void selectInventoryType(InventoryType type) {
    if (selectedInventoryType.data?.index == type.index) return;
    selectedInventoryType.onData(type);
    inventoryController.clearBasket();
    inventoryController.updateInventories(
        inventories.data?.where((e) => e.type == type).toList() ?? []);
  }

  void selectReceiptFile(File file) {
    receiptFile.onData(file);
  }

  Decimal qtyOfInventoryFoc(Inventory inventory) {
    for (var e in inventoryController.selectedInventories.keys) {
      Decimal totalQty = Decimal.value(
          inventoryController.selectedInventories[e]?.selectedQty);
      Decimal totalFoc = freeOfChargeInventories[e] ?? Decimal.value(0);

      if (totalFoc.amount > totalQty.amount) {
        freeOfChargeInventories.clear();
        break;
      }
    }
    // notifyListeners();

    return freeOfChargeInventories[inventory] ?? Decimal.value(0, decimal: 0);
  }

  void applyDiscount() {
    _normalizeCreditInputs();
  }

  Decimal _resolveMoqPrice(Inventory inventory, int selectedQty) {
    if (selectedQty <= 0) return inventory.price;
    List<InventoryPrice> tiers =
        trip.inventoryPrice.where((e) => e.id == inventory.id).toList();
    if (tiers.isEmpty) return inventory.price;

    tiers.sort((a, b) => a.moq.compareTo(b.moq));
    InventoryPrice? matched;
    for (final tier in tiers) {
      if (selectedQty >= tier.moq) {
        matched = tier;
      }
    }

    return (matched ?? tiers.first).price;
  }

  Decimal get totalPrice {
    Decimal total = inventoryController.totalPrice;

    Decimal totalFoc = Decimal.value(0);

    for (var e in freeOfChargeInventories.keys) {
      Decimal itemFoc =
          (freeOfChargeInventories[e] ?? Decimal.value(0)).times(e.price);
      totalFoc = totalFoc.add(itemFoc);
    }

    return total.minus(totalFoc);
    return Decimal.value(total.amount - totalFoc.amount);
  }

  Decimal get totalCollectable {
    Decimal totalPrice = this.totalPrice;
    Decimal discountPrice = discountCtrl.decimal;

    double shouldPay =
        totalPrice.amount - discountPrice.amount - creditOffset.amount;
    if (shouldPay < 0) {
      return Decimal.value(0);
    }

    return Decimal.value(shouldPay);
  }

  bool get canUseCreditOffset {
    return selectedPaymentMethod.data == PaymentMethod.credit &&
        trip.company.credit.isNegative;
  }

  bool get useCreditForTrip {
    return _useCreditForTrip;
  }

  String get customerCollectableDisplay {
    if (!trip.company.credit.isNegative) {
      return Decimal.value(0).toString();
    }
    return trip.company.credit.toString();
  }

  Decimal get maxCreditOffset {
    // Max editable pay-for-trip amount (paid_amount) is remaining after offset.
    if (selectedPaymentMethod.data != PaymentMethod.credit) {
      return Decimal.value(0);
    }
    double remaining = totalCollectable.amount;
    return Decimal.value(remaining < 0 ? 0 : remaining);
  }

  Decimal get creditOffset {
    // offset_amount for credit note uses collectable amount, capped by order total.
    if (!canUseCreditOffset) return Decimal.value(0);
    double orderTotal = totalPrice.amount - discountCtrl.decimal.amount;
    if (orderTotal < 0) {
      orderTotal = 0;
    }
    double collectableAmount = trip.company.credit.value.amount;
    double offset = collectableAmount > orderTotal ? orderTotal : collectableAmount;
    return Decimal.value(offset < 0 ? 0 : offset);
  }

  Decimal get paidAmount {
    if (selectedPaymentMethod.data != PaymentMethod.credit) {
      return Decimal.value(0);
    }
    if (!_useCreditForTrip) return Decimal.value(0);
    double entered = creditOffsetCtrl.amount;
    double max = maxCreditOffset.amount;
    double clamped = entered;
    if (clamped < 0) clamped = 0;
    if (clamped > max) clamped = max;
    return Decimal.value(clamped);
  }

  int get maxPartialQty {
    int total = 0;
    for (final focInventory in getFocInventoryV2) {
      if (!focInventory.isFoc && focInventory.inventory.price.amount > 0) {
        total += focInventory.inventory.unit.amount.toInt();
      }
    }
    return total;
  }

  void setPartialQty(int value) {
    partialQty = value;
    notifyListeners();
  }

  void addFocInventory(Inventory inventory, Decimal quantity) {
    if (freeOfChargeInventories.containsKey(inventory)) {
      freeOfChargeInventories[inventory] = quantity;
    } else {
      freeOfChargeInventories.addAll({inventory: quantity});
    }
    notifyListeners();
  }

  Future<List<InventoryType>> getInventories() async {
    try {
      inventories.onBusy();
      List<Inventory> list = await services.delivery
          .getListOfInventoryReadyForDelivery(
              trip, viewModels.inventory.inventories.data ?? []);
      if (list.isEmpty) {
        inventories.onEmpty();
      } else {
        inventories.onData(list);

        List<InventoryType> types = [];

        for (var e in list) {
          if (types.contains(e.type)) {
            continue;
          } else {
            types.add(e.type);
          }
        }
        inventoryTypes.onData(types);
        return types;
      }
    } catch (error) {
      inventories.onError(exception: error);
    }

    return [];
  }

  Future<void> getAvailablePaymentMethod() async {
    try {
      paymentMethods.onBusy();
      paymentMethods
          .onData(await services.delivery.getAvailablePaymentMethod());
    } catch (error) {
      paymentMethods.onError(exception: error);
    }
  }

  Future<void> selectPaymentMethod(PaymentMethod method) async {
    selectedPaymentMethod.onData(method);
    if (!method.hasReceipt) {
      receiptFile.onEmpty();
    }
    if (method != PaymentMethod.credit) {
      creditOffsetCtrl.currency = Decimal.value(0);
      paidAmountCtrl.currency = Decimal.value(0);
      _useCreditForTrip = false;
    }
    notifyListeners();
  }

  void toggleUseCreditForTrip(bool? value) {
    _useCreditForTrip = value ?? false;
    if (!_useCreditForTrip) {
      creditOffsetCtrl.currency = Decimal.value(0);
    } else {
      creditOffsetCtrl.currency = maxCreditOffset;
    }
    paidAmountCtrl.currency = Decimal.value(0);
    _normalizeCreditInputs();
  }

  void _handleCreditOffsetChanged() {
    _normalizeCreditInputs();
  }

  void _handlePaidAmountChanged() {
    _normalizeCreditInputs();
  }

  void _normalizeCreditInputs() {
    if (_isNormalizing) return;
    _isNormalizing = true;

    if (selectedPaymentMethod.data == PaymentMethod.credit) {
      double maxOffset = maxCreditOffset.amount;
      double offset = _useCreditForTrip ? creditOffsetCtrl.amount : 0;
      if (!canUseCreditOffset || !_useCreditForTrip) {
        offset = 0;
      } else if (offset > maxOffset) {
        offset = maxOffset;
      } else if (offset < 0) {
        offset = 0;
      }
      if ((offset - creditOffsetCtrl.amount).abs() > 0.001) {
        creditOffsetCtrl.currency = Decimal.value(offset);
      }

      // paidAmount input is sourced from creditOffsetCtrl for this flow.
      if (paidAmountCtrl.amount != 0) {
        paidAmountCtrl.currency = Decimal.value(0);
      }
    }

    _isNormalizing = false;
    notifyListeners();
  }

  // Legacy
  // List<FocInventory> get getFocInventory {
  //   List<FocInventory> inventories = [];
  //
  //   for (var inventory in inventoryController.selectedInventories.keys) {
  //     Decimal totalQty = Decimal.value(inventoryController.totalQtyByInventory(inventory));
  //     Decimal totalFoc = freeOfChargeInventories[inventory] ?? Decimal.value(0);
  //
  //     if (totalFoc.isZero) {
  //       inventories.add(
  //         FocInventory(
  //           inventory: Inventory(
  //             id: inventory.id,
  //             name: inventory.name,
  //             price: inventory.price,
  //             unit: Decimal.value(inventoryController.totalQtyByInventory(inventory)),
  //             type: inventory.type,
  //           ),
  //           isFoc: false,
  //         ),
  //       );
  //       continue;
  //     }
  //
  //     Decimal remainingQtyNotFoc = Decimal.value(totalQty.amount - totalFoc.amount);
  //
  //     if (remainingQtyNotFoc.isZero) {
  //       inventories.add(FocInventory(inventory: inventory, isFoc: true));
  //       continue;
  //     }
  //
  //     inventories.add(
  //       FocInventory(
  //         inventory: Inventory(
  //           id: inventory.id,
  //           name: inventory.name,
  //           price: inventory.price,
  //           unit: remainingQtyNotFoc,
  //           type: inventory.type,
  //         ),
  //         isFoc: false,
  //       ),
  //     );
  //
  //     inventories.add(
  //       FocInventory(
  //         inventory: Inventory(
  //           id: inventory.id,
  //           name: inventory.name,
  //           price: inventory.price,
  //           unit: totalFoc,
  //           type: inventory.type,
  //         ),
  //         isFoc: true,
  //       ),
  //     );
  //   }
  //
  //   return inventories;
  // }

  List<FocInventory> get getFocInventoryV2 {
    List<FocInventory> inventories = [];

    for (var inventory in inventoryController.selectedInventories.keys) {
      Decimal selectedQty =
          Decimal.value(inventoryController.selectedQtyByInventory(inventory));
      Decimal freeQty =
          Decimal.value(inventoryController.freeQtyByInventory(inventory));
      Decimal totalQty =
          Decimal.value(inventoryController.totalQtyByInventory(inventory));
      Decimal totalFoc = freeOfChargeInventories[inventory] ?? Decimal.value(0);

      if (totalFoc.isZero) {
        if (!selectedQty.isZero) {
          inventories.add(
            FocInventory(
              inventory: Inventory(
                id: inventory.id,
                name: inventory.name,
                price: inventoryController.unitPriceByInventory(inventory),
                unit: selectedQty,
                type: inventory.type,
              ),
              isFoc: false,
            ),
          );
        }
        if (!freeQty.isZero) {
          inventories.add(
            FocInventory(
              inventory: Inventory(
                id: inventory.id,
                name: inventory.name,
                price: inventoryController.unitPriceByInventory(inventory),
                unit: freeQty,
                type: inventory.type,
              ),
              isFoc: true,
            ),
          );
        }

        continue;
      }

      Decimal remainingQtyNotFoc =
          Decimal.value(totalQty.amount - totalFoc.amount);

      if (remainingQtyNotFoc.isZero) {
        inventories.add(
          FocInventory(
            inventory: Inventory(
              id: inventory.id,
              name: inventory.name,
              price: inventoryController.unitPriceByInventory(inventory),
              unit: totalFoc,
              type: inventory.type,
            ),
            isFoc: true,
          ),
        );
        continue;
      }

      inventories.add(
        FocInventory(
          inventory: Inventory(
            id: inventory.id,
            name: inventory.name,
            price: inventoryController.unitPriceByInventory(inventory),
            unit: remainingQtyNotFoc,
            type: inventory.type,
          ),
          isFoc: false,
        ),
      );

      inventories.add(
        FocInventory(
          inventory: Inventory(
            id: inventory.id,
            name: inventory.name,
            price: inventoryController.unitPriceByInventory(inventory),
            unit: totalFoc,
            type: inventory.type,
          ),
          isFoc: true,
        ),
      );
    }

    return inventories;
  }

  Future<Result<PaymentResult>> createOrder() async {
    try {
      if (selectedPaymentMethod.data == null) {
        throw BadRequestException(
            message: utils.translation
                .string(Label.neworder_text_selectpaymentmethod));
      }
      isBusy(true);
      Result<PaymentResult> result = await services.delivery.createOrder(
        trip,
        getFocInventoryV2,
        selectedPaymentMethod.data!,
        chequeCtrl.text,
        remarkCtrl.text,
        discountCtrl.decimal,
        totalCollectable,
        creditOffset,
        paidAmount,
        receiptFile.data,
        partialQty,
      );
      isBusy(false);
      if (result.isSuccess || result.isPending) {
        await viewModels.inventory
            .updateInventoriesAfterDelivery(getFocInventoryV2);
        await viewModels.trip.updateTripAfterDelivery(trip);
        viewModels.trip.refreshTrips();
      }
      return result;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }
    return Result.error("", null);
  }
}
