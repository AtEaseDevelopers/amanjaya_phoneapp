import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/presenter/data_state_presenter.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/grid_layout.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/model/driver.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/select_product_page.dart';
import 'package:ice/presentation%20/page/stock_transfer_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';
import 'package:ice/presentation%20/widget/ice_cube_icon.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';
import 'package:ice/presentation%20/widget/selection_dialog.dart';

class StockTransferSelectStockPage extends StatelessWidget {
  const StockTransferSelectStockPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.stocktransferselect_text_title)),
          SelectDriverPanel(),
          Expanded(
            child: InventorySection(),
          ),
          BasketButton(),
        ],
      ),
    );
  }
}

class SelectDriverPanel extends StatelessWidget {
  const SelectDriverPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<StockTransferViewModel>(
      child: (model) {
        return DataStatePresenter(
          state: model.drivers,
          onData: (drivers) {
            return UIButton.transparent(
              onTap: () {
                utils.dialog.showBottomSheetWithChild(
                  child: SelectionDialog<Driver>(
                    filterKeyword: (item) => item.name,
                    builder: (item) => Container(
                      width: double.infinity,
                      color: context.color.surface,
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                      child: UIText.text(text: item.name),
                    ),
                    items: drivers ?? [],
                    onSelected: (driver) {
                      model.selectDriver(driver);
                    },
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.all(16.0),
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: context.color.surface,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: DataStatePresenter(
                  state: model.selectedDriver,
                  onData: (selected) {
                    return Row(
                      children: [
                        Icon(
                          Icons.delivery_dining,
                          color: context.color.primary,
                        ),
                        const SizedBox(width: 4.0),
                        UIText.text(
                            text: selected?.name ??
                                (utils.environment.isOneOfTheApp([AppType.atube])
                                    ? context.string(Label.stocktransferselect_text_selectteam)
                                    : context.string(Label.stocktransferselect_text_selectdriver))),
                        const Spacer(),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: context.color.primary,
                        ),
                      ],
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class InventorySection extends StatelessWidget {
  const InventorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<StockTransferViewModel>(
      onBindReady: (model) {
        model.getInventories();
      },
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.inventories,
          onError: (state) {
            return ErrorStateWidget(state: state);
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

class BasketButton extends StatelessWidget {
  const BasketButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<StockTransferViewModel>(
      child: (stockModel) {
        return UIProvider<InventoryController>(
          viewModel: stockModel.inventoryController,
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
                          text: context.string(Label.stocktransferselect_text_transferstock),
                          textStyle: context.textStyle.bold.copyWith(color: context.color.onPrimary),
                        ),
                        UIText.text(
                          text: context.string(Label.stocktransferselect_text_totalitems, [model.totalItems.toString()]),
                          textStyle: context.textStyle.bold.copyWith(color: context.color.onPrimary),
                        ),
                      ],
                    ),
                    onTap: () {
                      if (stockModel.selectedDriver.data == null) {
                        utils.dialog.showDialogWithChild(
                          child: UIDialog.singleButton(
                            message: context.string(Label.stocktransferselect_dialog_desc_selectdriver),
                            action: context.string(Label.stocktransferselect_dialog_button_selectdriver),
                          ),
                        );
                        return;
                      }
                      if (model.totalItems == 0) {
                        utils.dialog.showDialogWithChild(
                          child: UIDialog.singleButton(
                            message: context.string(Label.stocktransferselect_dialog_desc_additem),
                            action: context.string(Label.stocktransferselect_dialog_button_additem),
                          ),
                        );
                        return;
                      }
                      utils.navigation.pushNamed(context, name: PageName.stock_transfer_confirmation.name);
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
