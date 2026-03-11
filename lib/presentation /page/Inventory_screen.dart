import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/grid_layout.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/presentation%20/widget/empty_logo.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';
import 'package:ice/presentation%20/widget/ice_cube_icon.dart';
import 'package:ice/presentation%20/widget/inventory_controllable_panel.dart';
import 'package:ice/presentation%20/widget/is_either_app_widget.dart';
import 'package:ice/viewmodel/inventory_viewmodel.dart';
import 'package:ice/viewmodel/trip_viewmodel.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBarPanel(
          title: context.string(Label.inventory_text_title),
          hasBack: false,
          action: IsEitherAppWidget(
            isOneOfTheApp: [AppType.atube],
            yes: () {
              return UIButton.transparent(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                onTap: () {
                  utils.navigation.pushNamed(context, name: PageName.self_assign_stock.name);
                },
                child: Icon(
                  CupertinoIcons.cube_box_fill,
                  color: context.color.primary,
                ),
              );
            },
            no: () {
              return Container(
                padding: const EdgeInsets.all(16.0),
                child: Icon(
                  Icons.arrow_back_outlined,
                  color: Colors.transparent,
                ),
              );
            },
          ),
        ),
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
                        UIText.text(text: context.string(Label.inventory_text_tripnotstart)),
                      ],
                    );
                  }
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      const InventoryPanel(),
                      Positioned(
                        right: 24.0,
                        left: 24.0,
                        bottom: 24.0,
                        child: CustomButton(
                          onTap: () {
                            utils.navigation.pushNamed(context, name: PageName.inventory_transaction.name);
                          },
                          name: context.string(Label.inventory_button_stockhistory),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class InventoryPanel extends StatelessWidget {
  const InventoryPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return InventoryScope(
      onBindReady: (model) {
        model.refreshInventories();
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
            return RefreshIndicator(
              onRefresh: () async {
                await model.refreshInventories();
              },
              child: ListView(
                padding: EdgeInsets.all(16.0),
                children: [
                  UIGridLayout(
                    column: 2,
                    spacing: 16.0,
                    runSpacing: 16.0,
                    children: list
                        .map(
                          (e) => InventoryItem(
                            inventory: e,
                            showPrice: false,
                            balance: e.unit.amount.toInt(),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
