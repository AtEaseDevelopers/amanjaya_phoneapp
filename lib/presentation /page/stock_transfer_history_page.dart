import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/stock_transfer.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/stock_transfer_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/presentation%20/widget/empty_logo.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';

class StockTransferHistoryPage extends StatelessWidget {
  const StockTransferHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            AppBarPanel(title: context.string(Label.stocktransfer_text_title)),
            Container(
              color: context.color.surface,
              child: TabBar(
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(
                    text: context.string(Label.stocktransfer_tab_text_request),
                  ),
                  Tab(
                    text: context.string(Label.stocktransfer_tab_text_approve),
                  ),
                ],
              ),
            ),
            Expanded(
              child: UIBindModel<StockTransferViewModel>(
                onBindReady: (model) {
                  model.refreshStockTransferList();
                },
                child: (model) {
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      ViewStatePresenter.noWrap(
                        viewState: model.stockTransferList,
                        onError: (state) {
                          return ErrorStateWidget(state: state);
                        },
                        onData: (stockTransfer) {
                          return TabBarView(
                            children: [
                              HistoryPanel(
                                stocks: stockTransfer.requestList,
                              ),
                              HistoryPanel(
                                stocks: stockTransfer.pendingList,
                              ),
                            ],
                          );
                        },
                      ),
                      Positioned(
                        left: 0.0,
                        right: 0.0,
                        bottom: 0.0,
                        child: ActionButton(),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HistoryPanel extends StatelessWidget {
  const HistoryPanel({super.key, required this.stocks});

  final List<TransferStock> stocks;

  List<TransferStock> get pendingStocks => stocks.where((e) => e.status == TransferStatus.pending).toList();

  List<TransferStock> get approvedStocks => stocks.where((e) => e.status == TransferStatus.approve).toList();

  List<TransferStock> get rejectedStocks => stocks.where((e) => e.status == TransferStatus.rejected).toList();

  @override
  Widget build(BuildContext context) {
    if (stocks.isEmpty) {
      return EmptyBoxLogo();
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 86.0),
      children: [
        StockListPanel(label: context.string(Label.stocktransfer_text_pending), stocks: pendingStocks),
        StockListPanel(label: context.string(Label.stocktransfer_text_accepted), stocks: approvedStocks),
        StockListPanel(label: context.string(Label.stocktransfer_text_rejected), stocks: rejectedStocks),
      ],
    );
  }
}

class StockListPanel extends StatelessWidget {
  const StockListPanel({super.key, required this.label, required this.stocks});

  final String label;
  final List<TransferStock> stocks;

  @override
  Widget build(BuildContext context) {
    if (stocks.isEmpty) {
      return Container();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
          child: UIText.text(
            text: label,
            textStyle: context.textStyle.bold,
          ),
        ),
        ...stocks
            .map(
              (e) => UIButton.transparent(
                onTap: () {
                  utils.navigation.pushNamed(context, name: PageName.stock_transfer_details.name, arguments: e);
                },
                child: Container(
                  color: context.color.surface,
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UIText.text(text: e.inventory.name),
                      UIText.text(text: e.inventory.unit.toString()),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: BottomSafeArea(
        child: CustomButton(
          name: context.string(Label.stocktransfer_button_stocktransfer),
          onTap: () {
            utils.navigation.pushNamed(context, name: PageName.stock_transfer_select_stock.name);
          },
        ),
      ),
    );
  }
}
