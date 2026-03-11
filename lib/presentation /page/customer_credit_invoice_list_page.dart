import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/customer_credit_list_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/empty_box_logo.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';

class CustomerCreditInvoiceListPage extends StatelessWidget {
  const CustomerCreditInvoiceListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CreditNoteScope(
            onBindReady: (model) {
              model.getCompanyDetails();
            },
            child: (model) {
              return Expanded(
                child: Column(
                  children: [
                    AppBarPanel(title: model.selectedCompany.data?.name ?? ""),
                    Expanded(
                      child: ViewStatePresenter.noWrap(
                        viewState: model.companyTransactionList,
                        onEmpty: (state) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              EmptyBoxLogo(),
                            ],
                          );
                        },
                        onData: (transactions) {
                          return TransactionPanel(
                            transactions: transactions,
                            onRefresh: () {
                              model.getCompanyDetails();
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class TransactionPanel extends StatefulWidget {
  final List<CompanyTransaction> transactions;
  final VoidCallback onRefresh;

  const TransactionPanel({super.key, required this.transactions, required this.onRefresh});

  @override
  State<TransactionPanel> createState() => _TransactionPanelState();
}

class _TransactionPanelState extends State<TransactionPanel> {
  final Map<String, List<CompanyTransaction>> transaction = {};

  @override
  void initState() {
    super.initState();
    _buildTransactionMap();
  }

  @override
  void didUpdateWidget(covariant TransactionPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.transactions != oldWidget.transactions) {
      transaction.clear();
      _buildTransactionMap();
      setState(() {});
    }
  }

  void _buildTransactionMap() {
    for (var e in widget.transactions) {
      String dateKey = utils.dateTime.format(format: "dd MMM yyyy", dateTime: e.date) ?? "";
      if (!transaction.containsKey(dateKey)) {
        transaction[dateKey] = [];
      }
      transaction[dateKey]?.add(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: transaction.keys.toList().map((e) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 12.0),
              child: UIText.text(text: e),
            ),
            ListView.separated(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return TransactionItem(transaction: transaction[e]!.elementAt(index), onRefresh: widget.onRefresh);
              },
              separatorBuilder: (context, index) {
                return Container();
              },
              itemCount: transaction[e]?.length ?? 0,
            ),
          ],
        );
      }).toList(),
    );
  }
}

class TransactionItem extends StatelessWidget {
  const TransactionItem({super.key, required this.transaction, required this.onRefresh});

  final CompanyTransaction transaction;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return UIButton.transparent(
      padding: EdgeInsets.zero,
      onTap: () async {
        if (transaction.type == TransactionType.invoice) {
          await utils.navigation.pushNamed(context, name: PageName.customer_credit_invoice_details.name, arguments: transaction.id);
        } else if (transaction.type == TransactionType.payment) {
          await utils.navigation.pushNamed(context, name: PageName.customer_credit_payment_details.name, arguments: transaction.id);
        } else if (transaction.type == TransactionType.deliveryOrder) {
          await utils.navigation.pushNamed(context, name: PageName.customer_credit_do_details.name, arguments: transaction.id);
        }
        onRefresh();
      },
      child: Container(
        color: context.color.surface,
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText.text(text: transaction.name),
                if (transaction.isConverted && transaction.type == TransactionType.deliveryOrder)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: UIText.text(
                        text: 'Converted',
                        textStyle: TextStyle( color: Colors.green),
                       
                      ),
                    ),
                  ),
                if (transaction.type == TransactionType.deliveryOrder && transaction.totalQty != null && transaction.fulfilledQty != null && transaction.totalQty != transaction.fulfilledQty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: UIText.text(
                      text: 'Qty: ${transaction.fulfilledQty}/${transaction.totalQty}',
                      textStyle: TextStyle(fontSize: 12.0, color: Colors.orange),
                    ),
                  ),
              ],
            ),
            Row(
              children: [
                UIText.text(text: transaction.amount.toString()),
                Icon(Icons.chevron_right),
              ],
            )
          ],
        ),
      ),
    );
  }
}
