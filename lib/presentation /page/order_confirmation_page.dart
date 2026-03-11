import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/dependency/viewmodel_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/presenter/data_state_presenter.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/image_view.dart';
import 'package:flutter_one/ui/widget/keyboard.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:flutter_one/ui/widget/view_ready.dart';
import 'package:flutter_one/utils/interface/image_picker.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/select_product_page.dart';
import 'package:ice/presentation%20/page/start_trip_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/ice_cube_icon.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';
import 'package:ice/presentation%20/widget/quantity_input_dialog.dart';

class OrderConfirmationPage extends StatelessWidget {
  const OrderConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          UIBindModel<NewOrderViewModel>(
            child: (model) {
              return AppBarPanel(title: model.trip.company.name);
            },
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                OrderSummaryPanel(),
                const SizedBox(height: 16.0),
                if (utils.environment.isOneOfTheApp([AppType.atube]))
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DiscountPanel(),
                      const SizedBox(height: 16.0),
                    ],
                  ),
                PaymentDetailsPanel(),
              ],
            ),
          ),
          ActionButton(),
        ],
      ),
    );
  }
}

class DiscountPanel extends StatelessWidget {
  const DiscountPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIConsumer<NewOrderViewModel>(
      builder: (context, model) {
        return Container(
          color: context.color.surface,
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText.text(text: context.string(Label.neworder_text_discount), textStyle: context.textStyle.bold),
              const SizedBox(height: 16.0),
              Row(
                children: [
                  Expanded(
                    child: UITextField.currency(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                      currencyController: model.discountCtrl,
                      enabledInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: context.color.border),
                      ),
                      focusedInputBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: context.color.primary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4.0),
                  CustomButton(
                    radius: 4,
                    name: context.string(Label.neworder_button_apply),
                    onTap: () {
                      utils.screen.detachPrimaryFocus();
                      model.applyDiscount();
                    },
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}

class OrderSummaryPanel extends StatelessWidget {
  const OrderSummaryPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIConsumer<NewOrderViewModel>(
      builder: (context, model) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  UIText.text(text: context.string(Label.neworder_text_ordersummary), textStyle: context.textStyle.bold),
                  UIButton.transparent(
                    onTap: () {
                      utils.navigation.back(context);
                    },
                    child: UIText.text(
                      text: context.string(Label.neworder_button_edit),
                      textStyle: context.textStyle.bold.copyWith(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
            ...model.inventoryController.selectedInventories.keys.map(
              (e) => ProductItem(inventory: e),
            ),
            Container(
              color: context.color.surface,
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  UIText.text(text: context.string(Label.neworder_text_ordertotal)),
                  UIButton.transparent(
                    onTap: () {
                      utils.navigation.back(context);
                    },
                    child: UIText.text(
                      text: model.totalPrice.toString(),
                      textStyle: context.textStyle.bold,
                    ),
                  ),
                ],
              ),
            ),
            if (model.selectedPaymentMethod.data == PaymentMethod.credit)
              Container(
                color: context.color.surface,
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    UIText.text(text: 'Partial Qty'),
                    UIText.text(
                      text: (model.partialQty ?? 0).toString(),
                      textStyle: context.textStyle.bold,
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class ProductItem extends StatelessWidget {
  final Inventory inventory;

  const ProductItem({super.key, required this.inventory});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<NewOrderViewModel>(
      child: (model) {
        return Column(
          children: [
            if (model.inventoryController.selectedQtyByInventory(inventory) > 0)
              Column(
                children: [
                  Container(
                    color: context.color.surface,
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6.0),
                          decoration: BoxDecoration(
                            border: Border.all(color: context.color.primary),
                          ),
                          child: UIText.text(text: "${model.inventoryController.selectedQtyByInventory(inventory)}x"),
                        ),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    UIText.text(text: inventory.name),
                                    UIText.text(
                                      text: context.string(
                                        Label.neworder_text_priceperunit,
                                        [model.inventoryController.unitPriceByInventory(inventory).toString()],
                                      ),
                                      textStyle: context.textStyle.regular.copyWith(fontSize: 12.0, color: context.color.primary),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8.0),
                              Expanded(
                                child: UIButton.transparent(
                                  padding: EdgeInsets.zero,
                                  onTap: utils.environment.isOneOfTheApp([AppType.atube])
                                      ? () {
                                          utils.dialog.showDialogWithChild(
                                            canDismiss: false,
                                            child: FocQuantityDialog(
                                              inventory: inventory,
                                              maxQuantity: model.inventoryController.selectedQtyByInventory(inventory),
                                              onQtyFreeOfCharge: (qty) {
                                                model.addFocInventory(inventory, qty);
                                              },
                                              selectedQty: model.qtyOfInventoryFoc(inventory),
                                            ),
                                          );
                                        }
                                      : null,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          UIText.text(
                                            text: "${model.inventoryController.totalPriceByInventory(inventory)}",
                                          ),
                                        ],
                                      ),
                                      if (utils.environment.isOneOfTheApp([AppType.atube]))
                                        UIText.text(
                                          textAlign: TextAlign.end,
                                          text: context.string(Label.neworder_text_itemfreeofcharge, [model.qtyOfInventoryFoc(inventory).toString()]),
                                          textStyle: context.textStyle.regular.copyWith(fontSize: 12.0, color: context.color.primary),
                                        ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 1.0,
                    width: double.infinity,
                    color: context.color.border.withAlpha(50),
                  ),
                ],
              ),
            if (model.inventoryController.freeQtyByInventory(inventory) > 0)
              Column(
                children: [
                  Container(
                    color: context.color.surface,
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6.0),
                          decoration: BoxDecoration(
                            border: Border.all(color: context.color.primary),
                          ),
                          child: UIText.text(text: "${model.inventoryController.freeQtyByInventory(inventory)}x"),
                        ),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        UIText.text(text: inventory.name),
                                        const SizedBox(width: 5.0),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
                                          decoration: BoxDecoration(
                                            color: Colors.green,
                                            borderRadius: BorderRadius.circular(6.0),
                                            border: Border.all(color: Colors.green, width: 2.0),
                                          ),
                                          child: UIText.text(
                                            text: "Free",
                                            textStyle: context.textStyle.bold.copyWith(color: Colors.white, fontSize: 10.0),
                                          ),
                                        ),
                                      ],
                                    ),
                                    UIText.text(
                                      text: context.string(
                                        Label.neworder_text_priceperunit,
                                        [model.inventoryController.unitPriceByInventory(inventory).toString()],
                                      ),
                                      textStyle: context.textStyle.regular.copyWith(fontSize: 12.0, color: context.color.primary),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 1.0,
                    width: double.infinity,
                    color: context.color.border.withAlpha(50),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class FocQuantityDialog extends StatefulWidget {
  const FocQuantityDialog({
    super.key,
    required this.inventory,
    required this.maxQuantity,
    required this.onQtyFreeOfCharge,
    required this.selectedQty,
  });

  final Inventory inventory;
  final int maxQuantity;
  final Function(Decimal) onQtyFreeOfCharge;
  final Decimal selectedQty;

  @override
  State<FocQuantityDialog> createState() => _FocQuantityDialogState();
}

class _FocQuantityDialogState extends State<FocQuantityDialog> {
  final CurrencyTextEditingController controller = CurrencyTextEditingController(Decimal.value(0));

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    controller.currency = widget.selectedQty;
  }

  void onConfirm() {
    double selectedQty = controller.amount;

    if (selectedQty > widget.maxQuantity) {
      utils.toast.short(message: context.string(Label.neworder_toast_exceedsproductquantity));
      return;
    }

    widget.onQtyFreeOfCharge(Decimal.value(selectedQty, decimal: 0));
    utils.navigation.back(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: context.color.surface,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IceCubeIcon(),
            UIText.text(
              text: widget.inventory.name,
              textStyle: context.textStyle.bold.copyWith(color: context.color.primary),
            ),
            const SizedBox(height: 4.0),
            UIText.text(text: context.string(Label.neworder_text_maxunit, [widget.maxQuantity.toString()])),
            const SizedBox(height: 16.0),
            UITextField.currency(
              currencyController: controller,
              contentPadding: const EdgeInsets.all(16.0),
              focusedInputBorder: OutlineInputBorder(
                borderSide: BorderSide(color: context.color.primary),
              ),
              enabledInputBorder: OutlineInputBorder(
                borderSide: BorderSide(color: context.color.border),
              ),
            ),
            const SizedBox(height: 24.0),
            CustomButton(
              name: context.string(Label.neworder_dialog_button_freeofcharge),
              onTap: () {
                onConfirm();
              },
            ),
            const SizedBox(height: 16.0),
            UIButton.border(
              padding: const EdgeInsets.all(16.0),
              onTap: () {
                utils.navigation.back(context);
              },
              radius: BorderRadius.circular(50.0),
              child: UIText.text(
                text: context.string(Label.neworder_dialog_button_cancel),
                textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentDetailsPanel extends StatelessWidget {
  const PaymentDetailsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIConsumer<NewOrderViewModel>(
      builder: (context, model) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  UIText.text(text: context.string(Label.neworder_text_paymentdetails), textStyle: context.textStyle.bold),
                ],
              ),
            ),
            PaymentMethodPanel(),
            Container(
              color: context.color.surface,
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  UIText.text(text: context.string(Label.neworder_text_totalcollectable)),
                  const Spacer(),
                  UIText.text(
                    text: model.selectedPaymentMethod.data == PaymentMethod.credit
                        ? model.customerCollectableDisplay
                        : "${model.totalCollectable}",
                  )
                ],
              ),
            ),
            Container(
              height: 1.0,
              width: double.infinity,
              color: context.color.border.withAlpha(50),
            ),
            DataStatePresenter(
              state: model.selectedPaymentMethod,
              onData: (method) {
                if (method != PaymentMethod.credit || !model.canUseCreditOffset) {
                  return Container();
                }
                return Container(
                  color: context.color.surface,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: Column(
                    children: [
                      if (model.canUseCreditOffset)
                        Row(
                          children: [
                            Checkbox(
                              value: model.useCreditForTrip,
                              shape: const CircleBorder(),
                              activeColor: context.color.primary,
                              onChanged: model.toggleUseCreditForTrip,
                            ),
                            Expanded(
                              child: UIText.text(text: context.string(Label.neworder_text_payfortrip)),
                            ),
                            SizedBox(
                              width: 120.0,
                              child: AbsorbPointer(
                                absorbing: !model.useCreditForTrip,
                                child: UITextField.currency(
                                  currencyController: model.creditOffsetCtrl,
                                  backgroundColor: context.color.border.withAlpha(40),
                                  contentPadding: const EdgeInsets.all(12.0),
                                  enabledInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.border)),
                                  focusedInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.primary)),
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
            if (model.selectedPaymentMethod.data == PaymentMethod.credit)
              Container(
                height: 1.0,
                width: double.infinity,
                color: context.color.border.withAlpha(50),
              ),
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIText.text(text: context.string(Label.neworder_text_remarks)),
                  const SizedBox(height: 8.0),
                  UITextField.general(
                    hint: context.string(Label.neworder_hint_text_typesomething),
                    backgroundColor: context.color.border.withAlpha(40),
                    controller: model.remarkCtrl,
                    contentPadding: const EdgeInsets.all(12.0),
                    maxLines: 4,
                    enabledInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.border)),
                    focusedInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.primary)),
                  ),
                ],
              ),
            )
          ],
        );
      },
    );
  }
}

class PaymentMethodPanel extends StatelessWidget {
  const PaymentMethodPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<NewOrderViewModel>(
      onBindReady: (model) {
        model.getAvailablePaymentMethod();
      },
      child: (model) {
        return DataStatePresenter(
          state: model.paymentMethods,
          onData: (list) {
            if (list == null || list.isEmpty) {
              return Container();
            }
            return DataStatePresenter(
              state: model.selectedPaymentMethod,
              onData: (method) {
                if (method == null) {
                  return Column(
                    children: [
                      UIButton.transparent(
                        onTap: () {
                          utils.dialog.showBottomSheetWithChild(
                            canDismiss: true,
                            child: PaymentMethodDialog(
                              paymentMethods: list,
                              onSelectMethod: (method) {
                                model.selectPaymentMethod(method);
                              },
                            ),
                          );
                        },
                        padding: EdgeInsets.zero,
                        child: Container(
                          color: context.color.surface,
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              UIImageView.asset(
                                width: 24.0,
                                height: 24.0,
                                assetPath: "assets/images/coin.png",
                              ),
                              const SizedBox(width: 4),
                              UIText.text(text: context.string(Label.neworder_text_selectpaymentmethod)),
                              const Spacer(),
                              Icon(Icons.chevron_right),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: 1.0,
                        width: double.infinity,
                        color: context.color.border.withAlpha(50),
                      ),
                    ],
                  );
                }
                return Column(
                  children: [
                    UIButton.transparent(
                      onTap: () {
                        utils.dialog.showBottomSheetWithChild(
                          canDismiss: true,
                          child: PaymentMethodDialog(
                            paymentMethods: list,
                            onSelectMethod: (method) {
                              model.selectPaymentMethod(method);
                            },
                          ),
                        );
                      },
                      padding: EdgeInsets.zero,
                      child: Container(
                        color: context.color.surface,
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                UIImageView.asset(
                                  width: 24.0,
                                  height: 24.0,
                                  assetPath: method.assetPath,
                                ),
                                const SizedBox(width: 4.0),
                                UIText.text(text: method.name),
                                const Spacer(),
                                Icon(Icons.chevron_right),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    ChequeBox(),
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

class ChequeBox extends StatelessWidget {
  const ChequeBox({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<NewOrderViewModel>(
      child: (model) {
        return DataStatePresenter(
          state: model.selectedPaymentMethod,
          onData: (method) {
            if (method == PaymentMethod.cheque) {
              return Container(
                color: context.color.surface,
                padding: const EdgeInsets.all(16.0),
                child: UITextField.general(
                  backgroundColor: context.color.surface,
                  contentPadding: const EdgeInsets.all(12.0),
                  controller: model.chequeCtrl,
                  hint: context.string(Label.neworder_hint_text_enterchequeno),
                  hintTextStyle: context.textStyle.hint,
                  enabledInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.border)),
                  focusedInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.primary)),
                ),
              );
            } else {
              return Container();
            }
          },
        );
      },
    );
  }
}

class PaymentMethodDialog extends StatelessWidget {
  final List<PaymentMethod> paymentMethods;
  final Function(PaymentMethod) onSelectMethod;

  const PaymentMethodDialog({super.key, required this.paymentMethods, required this.onSelectMethod});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: paymentMethods
          .map(
            (e) => Column(
              children: [
                UIButton.transparent(
                  padding: EdgeInsets.zero,
                  onTap: () {
                    print(e);
                    onSelectMethod(e);
                    utils.navigation.back(context);
                  },
                  child: Container(
                    color: context.color.surface,
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        UIImageView.asset(
                          width: 24.0,
                          height: 24.0,
                          assetPath: e.assetPath,
                        ),
                        const SizedBox(width: 4.0),
                        UIText.text(text: e.name),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 1.0,
                  width: double.infinity,
                  color: context.color.border.withAlpha(50),
                )
              ],
            ),
          )
          .toList(),
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<NewOrderViewModel>(
      child: (model) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          color: context.color.surface,
          child: BottomSafeArea(
            child: Row(
              children: [
                Expanded(
                  child: UIButton.border(
                    padding: const EdgeInsets.all(16.0),
                    onTap: () {
                      utils.navigation.back(context);
                    },
                    radius: BorderRadius.circular(50.0),
                    child: UIText.text(
                      text: context.string(Label.neworder_button_cancel),
                      textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                Expanded(
                  child: CustomButton(
                    name: context.string(Label.neworder_button_confirm),
                    onTap: () {
                      void showConfirmDialog() {
                        utils.dialog.showDialogWithChild(
                          child: TripScope(
                            child: (tripModel) {
                              return UIDialog.dualButton(
                                title: context.string(Label.neworder_confirmation_text_title),
                                message: context.string(Label.neworder_confirmation_text_description),
                                positive: context.string(Label.neworder_confirmation_button_positive),
                                negative: context.string(Label.neworder_confirmation_button_cancel),
                                onPositive: () async {
                                  Result result = await model.createOrder();
                                  if (result.isSuccess) {
                                    utils.navigation.goNamed(context, name: PageName.order_success.name, arguments: result);
                                  } else if (result.isPending) {
                                    utils.navigation.goNamed(context, name: PageName.order_pending.name, arguments: result);
                                  }
                                },
                              );
                            },
                          ),
                        );
                      }

                      if (model.selectedPaymentMethod.data == PaymentMethod.credit) {
                        /* utils.dialog.showDialogWithChild(
                          canDismiss: false,
                          child: QuantityInputDialog(
                            title: 'Enter quantity',
                            maxQuantity: model.maxPartialQty,
                            initialQty: Decimal.value(model.partialQty ?? 0, decimal: 0),
                            confirmButtonText: context.string(Label.neworder_confirmation_button_positive),
                            onConfirm: (qty) {
                              model.setPartialQty(qty.amount.toInt());
                              model.createOrder().then((result) {
                                if (result.isSuccess) {
                                  utils.navigation.goNamed(context, name: PageName.order_success.name, arguments: result);
                                } else if (result.isPending) {
                                  utils.navigation.goNamed(context, name: PageName.order_pending.name, arguments: result);
                                }
                              });
                            },
                          ),
                        ); */
                        showConfirmDialog();
                      } else {
                        showConfirmDialog();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
