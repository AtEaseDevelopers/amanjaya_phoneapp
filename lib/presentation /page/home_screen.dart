import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/data_state_presenter.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/grid_layout.dart';
import 'package:flutter_one/ui/widget/image_view.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/account.dart';
import 'package:ice/domain/model/statistic.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/presentation%20/widget/empty_logo.dart';
import 'package:ice/presentation%20/widget/error_logo.dart';
import 'package:ice/presentation%20/widget/language_toggle.dart';
import 'package:ice/presentation%20/widget/pending_logo.dart';
import 'package:ice/presentation%20/widget/success_logo.dart';
import 'package:ice/viewmodel/statistic_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<StatisticViewModel>(
      child: (model) {
        return Column(
          children: [
            HeaderPanel(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await model.refreshTripSummary();
                },
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    StatisticPanel(),
                    FunctionPanel(),
                    const SizedBox(height: 12.0),
                    VersionPanel(),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class FunctionPanel extends StatelessWidget {
  const FunctionPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      child: UIGridLayout(
        column: 4,
        spacing: 16.0,
        runSpacing: 16.0,
        children: [
          FunctionItem(
            assetPath: "assets/images/task-transfer.png",
            name: context.string(Label.home_item_text_tasktransfer),
            onTap: () {
              utils.navigation.pushNamed(context, name: PageName.task_transfer.name);
            },
          ),
          FunctionItem(
            assetPath: "assets/images/stock.png",
            name: context.string(Label.home_item_text_stocktransfer),
            onTap: () {
              utils.navigation.pushNamed(context, name: PageName.stock_transfer.name);
            },
          ),
          FunctionItem(
            assetPath: "assets/images/tag.png",
            name: context.string(Label.customerlist_text_creditnote),
            onTap: () {
              utils.navigation.pushNamed(context, name: PageName.credit_note.name);
            },
          ),
          FunctionItem(
            assetPath: "assets/images/summary.png",
            name: context.string(Label.home_item_text_endtripsummary),
            onTap: () {
              utils.navigation.pushNamed(context, name: PageName.end_trip_summary.name);
            },
          ),
          FunctionItem(
            assetPath: "assets/images/lorry.png",
            name: context.string(Label.home_item_text_pendingorder),
            onTap: () {
              utils.navigation.pushNamed(context, name: PageName.pending_order.name);
            },
          ),
        ],
      ),
    );
  }
}

class FunctionItem extends StatelessWidget {
  final String assetPath;
  final String name;
  final Function onTap;

  const FunctionItem({super.key, required this.name, required this.onTap, required this.assetPath});

  @override
  Widget build(BuildContext context) {
    return UIButton.transparent(
      onTap: onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(context.color.primary, BlendMode.srcIn),
            child: UIImageView.asset(
              width: 36.0,
              height: 36.0,
              assetPath: assetPath,
            ),
          ),
          const SizedBox(height: 4.0),
          UIText.text(
            text: name,
            textAlign: TextAlign.center,
            textStyle: context.textStyle.regular.copyWith(fontSize: 12.0),
          ),
        ],
      ),
    );
  }
}

class HeaderPanel extends StatelessWidget {
  const HeaderPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIProvider<ProfileViewModel>(
      viewModel: ProfileViewModel(),
      onBindReady: (model) {
        model.getAccountInfo();
      },
      child: (model) {
        return SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: DataStatePresenter(
                    state: model.account,
                    onData: (account) {
                      return UIText.text(
                        text: context.string(Label.home_text_welcome, [account?.name ?? ""]),
                        textStyle: context.textStyle.bold.copyWith(fontSize: 18.0),
                      );
                    },
                  ),
                ),
                LanguageToggle(),
                const SizedBox(width: 16.0),
                LogoutButton(),
              ],
            ),
          ),
        );
      },
    );
  }
}

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<ProfileViewModel>(
      child: (model) {
        return UIButton.transparent(
          onTap: () async {
            await model.logout();
            utils.navigation.goNamed(context, name: PageName.login.name);
          },
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Icon(
                Icons.logout,
                color: context.color.primary,
              ),
              const SizedBox(height: 4.0),
              UIText.text(
                text: context.string(Label.home_button_logout),
                textStyle: context.textStyle.regular.copyWith(fontSize: 12.0),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ProfileViewModel extends ViewModel {
  final ViewState<Account> account = ViewState();

  Future<void> getAccountInfo() async {
    try {
      account.onBusy();
      account.onData(await services.authenticate.getAccountInfo());
    } catch (error) {
      account.onError(exception: error);
    }
  }

  Future<bool> logout() async {
    try {
      isBusy(true);
      await services.authenticate.logout();
      isBusy(false);
    } catch (error) {
      isBusy(false);
    }

    return true;
  }
}

class StatisticPanel extends StatelessWidget {
  const StatisticPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return StatisticScope(
      onBindReady: (model) {
        model.refreshTripSummary();
      },
      child: (model) {
        return DataStatePresenter(
          state: model.tripSummary,
          onData: (tripSummary) {
            if (tripSummary == null) {
              return Container();
            }
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: UIGridLayout(
                column: 2,
                spacing: 16.0,
                runSpacing: 16.0,
                children: [
                  StatisticItem(
                    assetPath: "assets/images/shopping-cart.png",
                    label: context.string(Label.home_statistic_text_sales),
                    value: tripSummary.sales.toString(),
                    colorBackground: Colors.purple,
                  ),
                  StatisticItem(
                    assetPath: "assets/images/dollar.png",
                    label: context.string(Label.home_statistic_text_paymentcollected),
                    value: tripSummary.cash.toString(),
                    colorBackground: Colors.green,
                  ),
                  StatisticItem(
                    assetPath: "assets/images/shopping-cart.png",
                    label: context.string(Label.customerlist_text_creditnote),
                    value: tripSummary.credit.toString(),
                    colorBackground: Colors.pink,
                  ),
                  StatisticItem(
                    assetPath: "assets/images/bankin.png",
                    label: context.string(Label.home_statistic_text_bankin),
                    value: tripSummary.bankIn.toString(),
                    colorBackground: Colors.blue,
                  ),
                  StatisticItem(
                    assetPath: "assets/images/dollar.png",
                    label: context.string(Label.home_statistic_text_cashleft),
                    value: tripSummary.cashLeft.toString(),
                    colorBackground: Colors.red,
                  ),
                  StatisticItem(
                    assetPath: "assets/images/dollar.png",
                    label: context.string(Label.home_statistic_text_tng),
                    value: tripSummary.ewallet.toString(),
                    colorBackground: Colors.black,
                  ),
                  StatisticItem(
                    assetPath: "assets/images/stock.png",
                    label: context.string(Label.home_statistic_text_productsold),
                    value: tripSummary.totalProductSold.toString(),
                    colorBackground: Colors.orange,
                  ),
                  // StatisticItem(
                  //   assetPath: "assets/images/cheque.png",
                  //   label: context.string(Label.home_statistic_text_cheque),
                  //   value: tripSummary.cheque.toString(),
                  //   colorBackground: Colors.brown,
                  // ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class StatisticItem extends StatelessWidget {
  final String label;
  final String value;
  final String assetPath;
  final Color colorBackground;

  const StatisticItem({
    super.key,
    required this.label,
    required this.value,
    required this.assetPath,
    required this.colorBackground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.0,
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: colorBackground,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ColorFiltered(
                colorFilter: ColorFilter.mode(context.color.onPrimary, BlendMode.srcIn),
                child: UIImageView.asset(
                  width: 24.0,
                  height: 24.0,
                  assetPath: assetPath,
                ),
              ),
              const SizedBox(width: 12.0),
              UIText.text(
                text: value,
                textStyle: context.textStyle.bold.copyWith(fontSize: 20.0, color: context.color.onPrimary),
              ),
            ],
          ),
          const SizedBox(height: 8.0),
          UIText.text(
            text: label,
            textStyle: context.textStyle.regular.copyWith(
              color: context.color.onPrimary,
              fontSize: 14.0,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class VersionPanel extends StatelessWidget {
  const VersionPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FutureBuilder(
          future: utils.device.versionName,
          builder: (context, snapshot) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: UIText.text(
                text: context.string(Label.home_text_version, [snapshot.data ?? ""]),
                textStyle: context.textStyle.regular.copyWith(color: Colors.grey),
              ),
            );
          },
        ),
      ],
    );
  }
}

class UIGridLayout extends StatefulWidget {
  const UIGridLayout({
    super.key,
    required this.column,
    required this.spacing,
    required this.runSpacing,
    required this.children,
    this.minWidth,
  });

  final int column;
  final double spacing, runSpacing;
  final List<Widget> children;
  final double? minWidth;

  @override
  State<UIGridLayout> createState() => _UIGridLayoutState();
}

class _UIGridLayoutState extends State<UIGridLayout> {
  final GlobalKey _key = GlobalKey();
  double _itemWidth = 0.0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _setup();
    });
  }

  Future<void> _setup() async {
    await Future.delayed(const Duration(milliseconds: 50));
    _updateItemWidth(widget.column);
  }

  void _updateItemWidth(int column) {
    double panelWidth = utils.screen.sizeOfWidgetByKey(_key)?.width ?? 0.0;
    double calculatedWidth = (panelWidth - (widget.spacing * (column - 1))) / column;

    if (widget.minWidth != null && calculatedWidth < widget.minWidth!) {
      _updateItemWidth(column - 1);
    } else {
      setState(() {
        _itemWidth = calculatedWidth;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        key: _key,
        spacing: widget.spacing,
        runSpacing: widget.runSpacing,
        direction: Axis.horizontal,
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.start,
        children: _itemWidth == 0.0 ? [] : widget.children.map((e) => SizedBox(width: _itemWidth, child: e)).toList(),
      ),
    );
  }
}
