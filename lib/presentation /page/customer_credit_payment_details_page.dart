import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/presenter/data_state_presenter.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/invoice.dart';
import 'package:ice/domain/model/payment.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/customer_credit_list_page.dart';
import 'package:ice/presentation%20/page/pdf_preview_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';

class CustomerCreditPaymentDetailsPage extends StatelessWidget {
  const CustomerCreditPaymentDetailsPage({super.key, required this.paymentId});

  final String paymentId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CreditNoteScope(
        onBindReady: (model) {
          model.getPaymentById(paymentId);
        },
        child: (model) {
          return Column(
            children: [
              DataStatePresenter(
                state: model.payment,
                onData: (invoice) {
                  return AppBarPanel(title: context.string(Label.paymentdetails_text_title));
                },
              ),
              Expanded(
                child: ViewStatePresenter.noWrap(
                  viewState: model.payment,
                  onData: (payment) {
                    return ListView(
                      padding: const EdgeInsets.all(16.0),
                      children: [
                        PaymentPanel(payment: payment),
                      ],
                    );
                  },
                ),
              ),
              DataStatePresenter(
                state: model.payment,
                onData: (payment) {
                  return ActionButton(paymentId: payment?.id ?? "");
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

class PaymentPanel extends StatelessWidget {
  const PaymentPanel({super.key, required this.payment});

  final Payment payment;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BasicInfo(payment: payment),
      ],
    );
  }
}

class BasicInfo extends StatelessWidget {
  const BasicInfo({super.key, required this.payment});

  final Payment payment;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.0),
        color: context.color.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Item(label: context.string(Label.paymentdetails_text_total), value: "RM ${payment.totalAmount}"),
          const SizedBox(height: 8.0),
          Row(
            children: [
              Expanded(child: Item(label: context.string(Label.paymentdetails_text_updatecredit), value: "RM ${payment.updatedCredit.toString()}")),
              Expanded(child: Item(label: context.string(Label.paymentdetails_text_paidamount), value: "RM ${payment.paidAmount}")),
            ],
          ),
          const SizedBox(height: 8.0),
          Item(label: context.string(Label.paymentdetails_text_invoicefor), value: payment.to),
          const SizedBox(height: 8.0),
          if (payment.issueOn != null) Item(label: context.string(Label.paymentdetails_text_issueon), value: utils.dateTime.format(format: "dd-MM-yyyy HH:mm:ss", dateTime: payment.issueOn)!),
        ],
      ),
    );
  }
}

class Item extends StatelessWidget {
  const Item({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText.text(
          text: label,
          textStyle: context.textStyle.regular.copyWith(color: context.color.primary, fontSize: 14.0),
        ),
        UIText.text(text: value),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key, required this.paymentId});

  final String paymentId;

  @override
  Widget build(BuildContext context) {
    return UIProvider<PdfFileViewModel>(
      viewModel: PdfFileViewModel(),
      child: (model) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          color: context.color.surface,
          child: BottomSafeArea(
            child: CustomButton(
              name: context.string(Label.paymentdetails_button_preview),
              onTap: () async {
                File? file = await model.getCustomerPaymentFile(paymentId);
                if (file != null) {
                  router.pushNamed(name: PageName.pdf_viewer.name, arguments: PdfData(title: context.string(Label.pdfview_text_title_payment), pdfFile: file));
                }
              },
            ),
          ),
        );
      },
    );
  }
}
