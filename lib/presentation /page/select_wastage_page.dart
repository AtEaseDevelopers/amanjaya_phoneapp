import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/grid_layout.dart';
import 'package:flutter_one/ui/widget/image_view.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/domain/model/wastage.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';
import 'package:ice/presentation%20/widget/ice_cube_icon.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';

class SelectWastagePage extends StatelessWidget {
  const SelectWastagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.wastage_text_title)),
          Expanded(child: InventorySection()),
          WastageButton(),
        ],
      ),
    );
  }
}

class InventorySection extends StatelessWidget {
  const InventorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<EndTripViewModel>(
      onBindReady: (model) {
        model.getInventories();
      },
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.inventories,
          onError: (state) {
            return ErrorStateWidget(state: state);
          },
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
              showPrice: false,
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

class WastageButton extends StatelessWidget {
  const WastageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<EndTripViewModel>(
      child: (model) {
        return UIProvider<InventoryController>(
          viewModel: model.inventoryController,
          child: (model) {
            return UIConsumer<InventoryController>(
              builder: (context, model) {
                return Container(
                  margin: const EdgeInsets.all(24.0),
                  child: BottomSafeArea(
                    child: UIButton.solid(
                      radius: BorderRadius.circular(50.0),
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          UIText.text(
                            text: context.string(Label.wastage_button_text_wastage),
                            textStyle: context.textStyle.bold.copyWith(color: context.color.onPrimary),
                          ),
                          UIText.text(
                            text: context.string(Label.wastage_button_text_item, [model.totalItems.toString()]),
                            textStyle: context.textStyle.bold.copyWith(color: context.color.onPrimary),
                          ),
                        ],
                      ),
                      onTap: () {
                        utils.navigation.pushNamed(context, name: PageName.end_trip_confirmation.name);
                      },
                    ),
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

class EndTripViewModel extends ViewModel {
  final ViewState<List<Inventory>> inventories = ViewState();

  final InventoryController inventoryController = InventoryController();

  final CurrencyTextEditingController cashLeftCtrl = CurrencyTextEditingController(Decimal.value(0));

  final CurrencyTextEditingController advancedCtrl = CurrencyTextEditingController(Decimal.value(0));

  final CurrencyTextEditingController publicBankCtrl = CurrencyTextEditingController(Decimal.value(0));

  final CurrencyTextEditingController hongLeongCtrl = CurrencyTextEditingController(Decimal.value(0));

  List<Wastage> get wastage {
    return inventoryController.selectedInventories.keys.map((e) => Wastage(id: e.id, inventory: e, quantity: Decimal.value(inventoryController.selectedInventories[e]?.total))).toList();
  }

  Future<void> getInventories() async {
    try {
      inventories.onBusy();
      List<Inventory> list = await services.inventory.getListOfInventories();
      if (list.isEmpty) {
        inventories.onEmpty();
      } else {
        inventories.onData(list);
        inventoryController.updateInventories(list);
      }
    } catch (error) {
      inventories.onError(exception: error);
    }
  }

  Future<Result> endTrip() async {
    try {
      isBusy(true);
      Result result = await services.delivery.endTrip(cashLeftCtrl.decimal, advancedCtrl.decimal, publicBankCtrl.decimal, hongLeongCtrl.decimal, wastage);
      isBusy(false);
      return result;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }
    return Result.error("", null);
  }
}
