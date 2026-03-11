import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/dependency/viewmodel_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/grid_layout.dart';
import 'package:flutter_one/ui/widget/image_view.dart';
import 'package:flutter_one/ui/widget/keyboard.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:ice/domain/model/credit.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/presentation%20/widget/empty_logo.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';
import 'package:ice/presentation%20/widget/ice_cube_icon.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';

class SelfAssignStockPage extends StatelessWidget {
  const SelfAssignStockPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UIProvider<SelfAssignStockViewModel>(
      viewModel: SelfAssignStockViewModel(),
      child: (model) {
        return Scaffold(
          body: Column(
            children: [
              AppBarPanel(title: "Self Assign Stock"),
              Expanded(
                child: TripScope(
                  child: (model) {
                    return ViewStatePresenter.noWrap(
                      viewState: model.isTripStarted,
                      onError: (state) {
                        return ErrorStateWidget(state: state);
                      },
                      onData: (isStarted) {
                        if (!isStarted) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              EmptyBoxLogo(),
                              UIText.text(text: "Trip had not started"),
                            ],
                          );
                        }
                        return InventorySection();
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class InventorySection extends StatelessWidget {
  const InventorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<SelfAssignStockViewModel>(
      onBindReady: (model) {
        model.getAvailableInventories();
      },
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.inventories,
          onError: (state) {
            return ErrorStateWidget(state: state);
          },
          onData: (list) {
            return Column(
              children: [
                Expanded(
                  child: FilterableInventorySection(inventories: list),
                ),
                ActionButton(),
              ],
            );
          },
        );
      },
    );
  }
}

class FilterableInventorySection extends StatefulWidget {
  const FilterableInventorySection({super.key, required this.inventories});

  final List<Inventory> inventories;

  @override
  State<FilterableInventorySection> createState() => _FilterableInventorySectionState();
}

class _FilterableInventorySectionState extends State<FilterableInventorySection> {
  final TextEditingController _filterCtrl = TextEditingController();

  List<Inventory> _filterList = [];

  @override
  void initState() {
    _filterList = widget.inventories;
    super.initState();
  }

  // @override
  // void didUpdateWidget(covariant FilterableInventorySection oldWidget) {
  //   if (widget.inventories != oldWidget.inventories) {
  //     setState(() {});
  //   }
  //   super.didUpdateWidget(oldWidget);
  // }

  void filter(String text) {
    setState(() {
      _filterList = widget.inventories.where((e) => e.name.toLowerCase().contains(text.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16.0),
          child: UITextField.general(
            controller: _filterCtrl,
            enabledInputBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: Colors.transparent)),
            focusedInputBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: context.color.primary)),
            backgroundColor: context.color.surface,
            contentPadding: const EdgeInsets.all(16.0),
            prefixWidget: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Icon(Icons.search),
            ),
            hint: "Search",
            hintTextStyle: context.textStyle.light,
            onChanged: (text) {
              filter(text);
            },
          ),
        ),
        const SizedBox(height: 12.0),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16.0),
            itemBuilder: (context, index) {
              return InventoryItem(inventory: _filterList.elementAt(index));
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 12.0);
            },
            itemCount: _filterList.length,
          ),
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UIConsumer<SelfAssignStockViewModel>(
      builder: (context, model) {
        if (model.inventoryUpdated.isEmpty) {
          return Container();
        }
        return Container(
          color: context.color.surface,
          padding: const EdgeInsets.all(16.0),
          child: BottomSafeArea(
            child: CustomButton(
              name: "Update Stock",
              onTap: () async {
                Result<String> result = await model.submitSelfAssignStock();
                if (result.isSuccess) {
                  utils.navigation.pushNamed(context, name: PageName.self_assign_stock_success.name, arguments: result);
                }
              },
            ),
          ),
        );
      },
    );
  }
}

class InventoryItem extends StatelessWidget {
  const InventoryItem({super.key, required this.inventory});

  final Inventory inventory;

  @override
  Widget build(BuildContext context) {
    return UIBindModel<SelfAssignStockViewModel>(
      child: (model) {
        return UIButton.transparent(
          padding: EdgeInsets.zero,
          onTap: () {
            utils.dialog.showDialogWithChild(
              child: QuantityDialog(
                inventory: inventory,
                credit: Credit.parse(model.inventoryUpdated[inventory]?.value.amount ?? 0),
                onAdd: (credit) {
                  model.updateInventory(inventory, credit);
                },
                onMinus: (credit) {
                  model.updateInventory(inventory, credit);
                },
              ),
            );
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: context.color.surface,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              children: [
                UIImageView.asset(
                  assetPath: inventory.type.imgPath,
                  width: 32.0,
                  height: 32.0,
                ),
                const SizedBox(width: 4.0),
                Expanded(
                  child: UIText.text(
                    text: inventory.name,
                    textAlign: TextAlign.start,
                  ),
                ),
                const SizedBox(width: 4.0),
                UIConsumer<SelfAssignStockViewModel>(
                  builder: (context, model) {
                    Credit? credit = model.inventoryUpdated[inventory];
                    return UIText.text(
                      text: model.inventoryUpdated[inventory]?.toString() ?? "",
                      textStyle: context.textStyle.regular.copyWith(color: credit?.isNegative == true ? Colors.red : Colors.green),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class QuantityDialog extends StatefulWidget {
  const QuantityDialog({
    super.key,
    required this.inventory,
    required this.credit,
    required this.onAdd,
    required this.onMinus,
  });

  final Function(Credit) onAdd;
  final Function(Credit) onMinus;
  final Inventory inventory;
  final Credit credit;

  @override
  State<QuantityDialog> createState() => _QuantityDialogState();
}

class _QuantityDialogState extends State<QuantityDialog> {
  final CurrencyTextEditingController controller = CurrencyTextEditingController(Decimal.value(0));

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    controller.currency = Decimal.value(widget.credit.value.amount, decimal: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        decoration: BoxDecoration(
          color: context.color.surface,
          borderRadius: BorderRadius.circular(12.0),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IceCubeIcon(),
            UIText.text(text: widget.inventory.name),
            const SizedBox(height: 16.0),
            UITextField.currency(
              currencyController: controller,
              contentPadding: const EdgeInsets.all(12.0),
              focusedInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.primary)),
              enabledInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.border)),
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Expanded(
                  child: UIButton.solid(
                    padding: const EdgeInsets.all(16.0),
                    colorPrimary: Colors.red,
                    onTap: () {
                      widget.onMinus(Credit(isNegative: true, value: Decimal.value(controller.amount, decimal: 0)));
                      utils.navigation.back(context);
                    },
                    radius: BorderRadius.circular(50.0),
                    child: Icon(
                      Icons.remove,
                      color: context.color.onPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 12.0),
                Expanded(
                  child: UIButton.solid(
                    padding: const EdgeInsets.all(16.0),
                    colorPrimary: Colors.green,
                    onTap: () {
                      widget.onAdd(Credit(isNegative: false, value: Decimal.value(controller.amount, decimal: 0)));
                      utils.navigation.back(context);
                    },
                    radius: BorderRadius.circular(50.0),
                    child: Icon(
                      Icons.add,
                      color: context.color.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            UIButton.border(
              padding: const EdgeInsets.all(16.0),
              onTap: () {
                utils.navigation.back(context);
              },
              radius: BorderRadius.circular(50.0),
              child: UIText.text(
                text: "Cancel",
                textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SelfAssignStockViewModel extends ViewModel {
  final ViewState<List<Inventory>> inventories = ViewState();

  final Map<Inventory, Credit> inventoryUpdated = {};

  void updateInventory(Inventory inventory, Credit credit) {
    if (inventoryUpdated.containsKey(inventory)) {
      inventoryUpdated[inventory] = credit;
    } else {
      inventoryUpdated.addAll({
        inventory: credit,
      });
    }
    notifyListeners();
  }

  Future<void> getAvailableInventories() async {
    try {
      inventories.onBusy();
      inventories.onData(await services.inventory.getAllProduct());
    } catch (error) {
      inventories.onError(exception: error);
    }
  }

  Future<Result<String>> submitSelfAssignStock() async {
    try {
      isBusy(true);
      Result<String> result = await services.inventory.selfAssignStock(inventoryUpdated);
      isBusy(false);

      return result;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return Result.error("", null);
  }
}
