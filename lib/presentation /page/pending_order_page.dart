import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/order.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/empty_logo.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';

class PendingOrderPage extends StatelessWidget {
  const PendingOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return UIProvider<PendingOrderViewModel>(
      viewModel: PendingOrderViewModel(),
      onBindReady: (model) {
        model.getPendingOrder();
      },
      child: (model) {
        return Scaffold(
          body: Column(
            children: [
              AppBarPanel(title: context.string(Label.pendingorder_text_title)),
              Expanded(
                child: ViewStatePresenter.noWrap(
                  viewState: model.orders,
                  onEmpty: (state) {
                    return EmptyLogo();
                  },
                  onError: (state) {
                    return ErrorStateWidget(state: state);
                  },
                  onData: (orders) {
                    return Column(
                      children: [
                        Expanded(
                          child: ListView(
                            padding: const EdgeInsets.all(16.0),
                            children: orders.map((e) => PendingOrderPanel(order: e)).toList(),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: CustomButton(
                            name: context.string(Label.pendingorder_button_submitpendingorder),
                            onTap: () async {
                              bool success = await model.submitPendingOrder();
                              if (success) {
                                model.getPendingOrder();
                              }
                            },
                          ),
                        ),
                      ],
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

class PendingOrderPanel extends StatelessWidget {
  final Order order;

  const PendingOrderPanel({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: context.color.surface,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText.text(
            text: order.invoiceNo,
            textStyle: context.textStyle.regular.copyWith(fontSize: 12.0),
          ),
          const SizedBox(height: 6.0),
          UIText.text(text: order.companyName),
        ],
      ),
    );
  }
}

class PendingOrderViewModel extends ViewModel {
  final ViewState<List<Order>> orders = ViewState();

  Future<void> getPendingOrder() async {
    try {
      orders.onBusy();
      List<Order> list = await services.delivery.getListOfPendingOrder();
      if (list.isEmpty) {
        orders.onEmpty();
      } else {
        orders.onData(list);
      }
    } catch (error) {
      orders.onError(exception: error);
    }
  }

  Future<bool> submitPendingOrder() async {
    try {
      isBusy(true);
      bool success = await services.delivery.submitPendingOrder();
      isBusy(false);
      return success;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return false;
  }
}
