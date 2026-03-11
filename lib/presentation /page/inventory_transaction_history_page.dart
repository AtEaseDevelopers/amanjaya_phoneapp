import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/utils/exception/exception.dart';
import 'package:flutter_one/utils/implementation/datetime_impl.dart';
import 'package:ice/domain/model/transaction_history.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/Inventory_screen.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/empty_logo.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';

class InventoryTransactionHistoryPage extends StatelessWidget {
  const InventoryTransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UIProvider<StockTransactionViewModel>(
      viewModel: StockTransactionViewModel(),
      onBindReady: (model) {
        model.getTransactionHistories();
      },
      child: (model) {
        return Scaffold(
          body: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                AppBarPanel(title: context.string(Label.stocktransaction_text_title)),
                const SelectDatePanel(),
                Container(
                  color: context.color.surface,
                  child: TabBar(
                    dividerColor: Colors.transparent,
                    tabs: [
                      Tab(text: context.string(Label.stocktransaction_tab_text_in)),
                      Tab(text: context.string(Label.stocktransaction_tab_text_out)),
                    ],
                  ),
                ),
                Expanded(
                  child: ViewStatePresenter.noWrap(
                    viewState: model.histories,
                    onError: (state) {
                      return ErrorStateWidget(state: state);
                    },
                    onData: (histories) {
                      return TabBarView(
                        children: [
                          HistoryPanel(histories: model.incoming),
                          HistoryPanel(histories: model.outgoing),
                        ],
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

class SelectDatePanel extends StatelessWidget {
  const SelectDatePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIBindModel<StockTransactionViewModel>(
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.selectedDate,
          onData: (date) {
            return UIButton.transparent(
              onTap: () async {
                DateTime? dateTime = await showDatePicker(context: context, firstDate: DateTime(1970), lastDate: DateTime.now());
                if (dateTime != null) {
                  model.selectDate(dateTime);
                }
              },
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    UIText.text(
                      text: utils.dateTime.format(format: "yyyy-MM-dd", dateTime: date),
                      textStyle: context.textStyle.bold.copyWith(color: context.color.primary, fontSize: 20.0),
                    ),
                    const SizedBox(width: 4.0),
                    Icon(Icons.keyboard_arrow_down_outlined, color: context.color.primary, size: 32.0),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class HistoryPanel extends StatelessWidget {
  final List<TransactionHistory> histories;

  const HistoryPanel({super.key, required this.histories});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: histories.where((e) => e.transaction.isNotEmpty).map((e) => TransactionPanel(history: e)).toList(),
    );
  }
}

class TransactionPanel extends StatelessWidget {
  final TransactionHistory history;

  const TransactionPanel({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: UIText.text(
            text: history.title,
            textStyle: context.textStyle.bold.copyWith(fontSize: 16.0),
          ),
        ),
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Item(transaction: history.transaction.elementAt(index));
          },
          separatorBuilder: (context, index) {
            return Container();
          },
          itemCount: history.transaction.length,
        ),
      ],
    );
  }
}

class Item extends StatelessWidget {
  final InventoryTransaction transaction;

  const Item({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.color.surface,
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          UIText.text(text: transaction.name),
          UIText.text(text: transaction.quantity.toString()),
        ],
      ),
    );
  }
}

class StockTransactionViewModel extends ViewModel {
  final ViewState<DateTime> selectedDate = ViewState()..onData(DateTime.now());

  final ViewState<List<TransactionHistory>> histories = ViewState();

  List<TransactionHistory> get incoming => histories.data?.sublist(0, 2) ?? [];

  List<TransactionHistory> get outgoing => histories.data?.sublist(2, 5) ?? [];

  Future<void> getTransactionHistories() async {
    try {
      histories.onBusy();
      histories.onData(await services.inventory.getTransactionHistory(selectedDate.data!));
    } catch (error) {
      histories.onError(exception: error);
    }
  }

  Future<void> selectDate(DateTime date) async {
    selectedDate.onData(date);
    getTransactionHistories();
  }
}
