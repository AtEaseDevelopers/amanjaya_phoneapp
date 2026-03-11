import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/grid_layout.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:flutter_one/ui/widget/view_ready.dart';
import 'package:flutter_one/ui/widget/view_resume.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/trip.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/ice_cube_icon.dart';

class InventoryControllablePanel extends StatelessWidget {
  const InventoryControllablePanel({
    super.key,
    required this.controller,
    required this.showPrice,
    required this.isControllable,
    required this.campaignInventory,
    required this.specialOffer,
    this.showBalance = true,
    this.enforceStockLimit = true,
  });

  final bool showPrice;
  final bool isControllable;
  final bool showBalance;
  final bool enforceStockLimit;
  final InventoryController controller;
  final List<CampaignInventory>? campaignInventory;
  final List<SpecialOffer>? specialOffer;

  SpecialOffer? offerByProduct(String productId) {
    return specialOffer?.where((e) => productId == e.productId).firstOrNull;
  }

  @override
  Widget build(BuildContext context) {
    return UIProvider<InventoryController>(
      viewModel: controller,
      child: (model) {
        return UIConsumer<InventoryController>(
          builder: (context, model) {
            return ListView(
              padding: EdgeInsets.all(16.0),
              children: [
                UIGridLayout(
                  column: 2,
                  spacing: 16.0,
                  runSpacing: 16.0,
                  children: model.inventories
                      .map(
                        (e) => GestureDetector(
                          onTap: isControllable
                              ? () {
                                  utils.dialog.showDialogWithChild(
                                    canDismiss: false,
                                    child: ProductItemDialog(
                                      inventory: e,
                                      selectedQty: model.totalQtyByInventory(e),
                                      showBalance: showBalance,
                                      enforceStockLimit: enforceStockLimit,
                                      onAddInventory: (inventory, quantity) {
                                        model.addInventories(inventory, quantity, campaignInventory);
                                      },
                                    ),
                                  );
                                }
                              : null,
                          child: InventoryItem(
                            inventory: e,
                            showPrice: showPrice,
                            balance: model.balanceByInventory(e),
                            showBalance: showBalance,
                            extra: offerByProduct(e.id) == null ? null : SpecialOfferPanel(offer: offerByProduct(e.id)!, totalSelected: model.selectedQtyByInventory(e)),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class SpecialOfferPanel extends StatelessWidget {
  final SpecialOffer offer;
  final int totalSelected;

  int get buyMore => offer.balance - totalSelected;

  const SpecialOfferPanel({super.key, required this.offer, required this.totalSelected});

  @override
  Widget build(BuildContext context) {
    return UIText.autoSize(
      text: context.string(Label.neworder_text_specialoffer, [(buyMore < 0 ? 0 : buyMore).toString(), offer.newPrice.toString()]),
      maxLines: 3,
      textAlign: TextAlign.center,
      minFontSize: 10.0,
      textStyle: context.textStyle.regular.copyWith(fontSize: 12.0, color: context.color.primary),
    );
  }
}

class InventoryItem extends StatelessWidget {
  final Inventory inventory;
  final int balance;
  final bool showPrice;
  final bool showBalance;
  final Widget? extra;

  const InventoryItem({
    super.key,
    required this.inventory,
    required this.balance,
    required this.showPrice,
    this.showBalance = true,
    this.extra,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.color.surface,
        borderRadius: BorderRadius.circular(16.0),
      ),
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          inventory.type.logo,
          const SizedBox(height: 8.0),
          UIText.text(
            text: inventory.name,
            textStyle: context.textStyle.bold,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6.0),
          if (showPrice)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText.text(
                  text: "RM ${inventory.price}",
                  textStyle: context.textStyle.light,
                ),
                const SizedBox(height: 6.0),
              ],
            ),
          if (showBalance)
            UIText.text(
              text: context.string(Label.inventory_text_unit, [balance.toString()]),
              textStyle: context.textStyle.light,
            ),
          if (extra != null)
            Column(
              children: [
                const SizedBox(height: 12.0),
                extra!,
              ],
            )
        ],
      ),
    );
  }
}

class ProductItemDialog extends StatefulWidget {
  const ProductItemDialog({
    super.key,
    required this.inventory,
    required this.onAddInventory,
    required this.selectedQty,
    this.showBalance = true,
    this.enforceStockLimit = true,
  });

  final Inventory inventory;
  final int selectedQty;
  final Function(Inventory, int) onAddInventory;
  final bool showBalance;
  final bool enforceStockLimit;

  @override
  State<ProductItemDialog> createState() => _ProductItemDialogState();
}

class _ProductItemDialogState extends State<ProductItemDialog> {
  // final CurrencyTextEditingController quantityCtrl = CurrencyTextEditingController(Decimal.value(0, decimal: 0));

  Decimal balance = Decimal.value(0);

  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    controller.text = widget.selectedQty.toString();
    balance = Decimal.value(widget.inventory.unit.amount.toInt() - widget.selectedQty, decimal: 0);
  }

  void addItem() {
    int quantity = int.parse(controller.text);
    quantity = quantity + 1;
    if (widget.enforceStockLimit && quantity > widget.inventory.unit.amount && widget.inventory.price.amount > 0) return;
    controller.text = quantity.toString();
    balance = Decimal.value(widget.inventory.unit.amount - quantity, decimal: 0);
    setState(() {});
  }

  void minusItem() {
    int quantity = int.parse(controller.text);
    quantity = quantity - 1;
    if (quantity < 0) return;
    controller.text = quantity.toString();
    balance = Decimal.value(widget.inventory.unit.amount - quantity, decimal: 0);
    setState(() {});
  }

  void onAddBasket() {
    int quantitySelected = int.parse(controller.text);
    double quantityExists = widget.inventory.unit.amount;
    if (widget.enforceStockLimit && quantitySelected > quantityExists && widget.inventory.price.amount > 0) {
      utils.toast.short(message: context.string(Label.inventory_toast_exceedsquantitylimit));
      return;
    }
    widget.onAddInventory(widget.inventory, quantitySelected.toInt());
    utils.navigation.back(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: context.color.surface,
          borderRadius: BorderRadius.all(Radius.circular(12.0)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            UIText.text(
              text: widget.inventory.name,
              textStyle: context.textStyle.bold.copyWith(fontSize: 20.0),
            ),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIButton.solid(
                  colorPrimary: context.color.primary.withAlpha(150),
                  onTap: () {
                    minusItem();
                  },
                  padding: const EdgeInsets.all(8.0),
                  radius: BorderRadius.circular(50.0),
                  child: Icon(
                    Icons.exposure_minus_1,
                    color: context.color.onPrimary,
                  ),
                ),
                const SizedBox(width: 16.0),
                SizedBox(
                  width: 86.0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.withAlpha(50),
                    ),
                    child: UITextField.general(
                      controller: controller,
                      enabledInputBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent), borderRadius: BorderRadius.circular(5.0)),
                      focusedInputBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent), borderRadius: BorderRadius.circular(5.0)),
                      backgroundColor: Colors.grey.withAlpha(50),
                      contentPadding: const EdgeInsets.all(16.0),
                      maxLines: 1,
                      inputType: TextInputType.number,
                      formatters: [FilteringTextInputFormatter.digitsOnly],
                    ),

                    // child: UITextField.currency(
                    //   currencyController: quantityCtrl,
                    //   enabledInputBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent), borderRadius: BorderRadius.circular(5.0)),
                    //   focusedInputBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent), borderRadius: BorderRadius.circular(5.0)),
                    //   backgroundColor: Colors.grey.withAlpha(50),
                    //   contentPadding: const EdgeInsets.all(16.0),
                    //   maxLines: 1,
                    // ),
                  ),
                ),
                const SizedBox(width: 16.0),
                UIButton.solid(
                  onTap: () {
                    addItem();
                  },
                  padding: const EdgeInsets.all(8.0),
                  radius: BorderRadius.circular(50.0),
                  child: Icon(
                    Icons.plus_one,
                    color: context.color.onPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            if (widget.showBalance)
              UIText.text(
                text: context.string(Label.inventory_text_remainingbalance, [balance.toString()]),
                textStyle: context.textStyle.light,
              ),
            const SizedBox(
              height: 32.0,
            ),
            CustomButton(
              name: context.string(Label.inventory_button_addtobasket),
              onTap: () {
                onAddBasket();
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
                text: context.string(Label.inventory_button_cancel),
                textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InventoryController extends ViewModel {
  Decimal Function(Inventory inventory, int selectedQty)? priceResolver;
  final Map<Inventory, InventoryQty> selectedInventories = {};
  List<Inventory> inventories = [];

  void updateInventories(List<Inventory> inventories) {
    this.inventories = inventories;
    notifyListeners();
  }

  int get totalItems {
    int qty = 0;
    for (var e in selectedInventories.values) {
      qty += e.total;
    }
    return qty;
  }

  Decimal get totalPrice {
    double amount = 0;
    selectedInventories.forEach((inventory, itemQty) {
      Decimal unitPrice = unitPriceByInventory(inventory);
      amount += unitPrice.amount * itemQty.selectedQty;
    });
    return Decimal.value(amount);
  }

  int totalQtyByInventory(Inventory inventory) {
    return selectedInventories[inventory]?.total ?? 0;
  }

  int selectedQtyByInventory(Inventory inventory) {
    return selectedInventories[inventory]?.selectedQty ?? 0;
  }

  int freeQtyByInventory(Inventory inventory) {
    return selectedInventories[inventory]?.giftQty ?? 0;
  }

  Decimal totalPriceByInventory(Inventory inventory) {
    int qty = selectedInventories[inventory]?.selectedQty ?? 0;
    Decimal unitPrice = unitPriceByInventory(inventory);
    return Decimal.value(qty * unitPrice.amount);
  }

  Decimal unitPriceByInventory(Inventory inventory) {
    int selectedQty = selectedQtyByInventory(inventory);
    return priceResolver?.call(inventory, selectedQty) ?? inventory.price;
  }

  int balanceByInventory(Inventory inventory) {
    Inventory? item = inventories.where((e) => e.id == inventory.id).firstOrNull;

    if (item == null) return 0;

    int selectedQty = selectedInventories[inventory]?.total ?? 0;

    return item.unit.amount.toInt() - selectedQty;
  }

  Future<void> addInventories(Inventory inventory, int quantity, List<CampaignInventory>? campaigns) async {
    if (selectedInventories.containsKey(inventory) == false) {
      selectedInventories.addAll({inventory: InventoryQty(selectedQty: quantity, giftQty: 0)});
    } else {
      selectedInventories[inventory] = InventoryQty(selectedQty: quantity, giftQty: 0);
    }

    if (quantity == 0) {
      selectedInventories.remove(inventory);
    }

    if (campaigns != null) {
      _handleCampaignsFlow(campaigns);
    }

    notifyListeners();
  }

  void _handleCampaignsFlow(List<CampaignInventory> campaigns) {
    for (var campaign in campaigns) {
      String campaignProductId = campaign.productId;
      int campaignRequiredQty = campaign.achieveQty;

      {
        // Check user got selected product that in campaign
        Inventory? selectedInventory = selectedInventories.keys.where((e) => e.id == campaignProductId).firstOrNull;
        if (selectedInventory == null) continue;

        // User had product that participate in campaign, check the quantity reach the campaign requirement
        int selectedQty = selectedInventories[selectedInventory]?.selectedQty ?? 0;
        if (selectedQty < campaignRequiredQty) continue;
      }

      String freeProductId = campaign.freeProductId;
      int freeProductQty = campaign.freeProductQty;

      {
        // Check lorry has inventories product and enough to give user ?
        Inventory? inventory = inventories.where((e) => e.id == freeProductId).firstOrNull;
        if (inventory == null) continue;

        int totalStock = inventory.unit.amount.toInt();
        Inventory? selectedProduct = selectedInventories.keys.where((e) => e.id == freeProductId).firstOrNull;

        // If user previously no add the free product in basket, check the free quantity enough to give user ?
        if (selectedProduct == null && freeProductQty < totalStock) continue;

        // If user previously added the free product in basket
        InventoryQty inventoryQty = selectedInventories[selectedProduct]!;
        int totalToGiveUser = inventoryQty.selectedQty + freeProductQty;
        if (totalStock < totalToGiveUser) continue;
      }

      {
        // Until this stage, user eligible and lorry has enough stock to provide free product
        Inventory inventory = inventories.firstWhere((e) => e.id == freeProductId); // confirm has product
        Inventory? freeProduct = selectedInventories.keys.where((e) => e.id == freeProductId).firstOrNull;
        InventoryQty? inventoryQty = selectedInventories[freeProduct];
        if (freeProduct == null) {
          selectedInventories.addAll({inventory: InventoryQty(selectedQty: 0, giftQty: freeProductQty)});
        } else {
          selectedInventories[inventory] = InventoryQty(selectedQty: inventoryQty?.selectedQty ?? 0, giftQty: freeProductQty);
        }
      }
    }
  }

  void clearBasket() {
    selectedInventories.clear();
    notifyListeners();
  }
}
