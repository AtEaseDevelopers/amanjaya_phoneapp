import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';
import 'package:ice/viewmodel/return_viewmodel.dart';

class ReturnSelectProductPage extends StatelessWidget {
  const ReturnSelectProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.return_text_title)),
          Expanded(
            child: ReturnInventorySection(),
          ),
          ReturnBasketButton(),
        ],
      ),
    );
  }
}

class ReturnInventorySection extends StatelessWidget {
  const ReturnInventorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<ReturnViewModel>(
      onBindReady: (model) {
        model.getProducts();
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
            return InventoryControllablePanel(
              controller: model.inventoryController,
              showPrice: true,
              showBalance: false,
              enforceStockLimit: false,
              isControllable: true,
              campaignInventory: null,
              specialOffer: null,
            );
          },
        );
      },
    );
  }
}

class ReturnBasketButton extends StatelessWidget {
  const ReturnBasketButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<ReturnViewModel>(
      child: (model) {
        return UIProvider<InventoryController>(
          viewModel: model.inventoryController,
          child: (controller) {
            return UIConsumer<InventoryController>(
              builder: (context, controller) {
                return Container(
                  margin: const EdgeInsets.all(24.0),
                  child: UIButton.solid(
                    radius: BorderRadius.circular(50.0),
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        UIText.text(
                          text: context.string(Label.return_button_basket, [controller.totalItems.toString()]),
                          textStyle: context.textStyle.bold.copyWith(color: context.color.onPrimary),
                        ),
                        UIText.text(
                          text: "RM ${controller.totalPrice}",
                          textStyle: context.textStyle.bold.copyWith(color: context.color.onPrimary),
                        ),
                      ],
                    ),
                    onTap: () {
                      if (controller.totalItems == 0) {
                        utils.dialog.showDialogWithChild(
                          child: UIDialog.singleButton(
                            message: context.string(Label.return_text_emptycart),
                            action: context.string(Label.return_button_ok),
                          ),
                        );
                        return;
                      }
                      utils.navigation.pushNamed(context, name: PageName.return_summary.name);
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
