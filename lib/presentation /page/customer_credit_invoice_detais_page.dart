import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/presenter/data_state_presenter.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/model/inventory.dart';
import 'package:ice/domain/model/invoice.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/customer_credit_list_page.dart';
import 'package:ice/presentation%20/page/pdf_preview_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/error_state_widget.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';

class CustomerCreditInvoiceDetailsPage extends StatelessWidget {
  const CustomerCreditInvoiceDetailsPage({super.key, required this.invoiceId});

  final String invoiceId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CreditNoteScope(
        onBindReady: (model) {
          model.getInvoiceById(invoiceId);
        },
        child: (model) {
          return Column(
            children: [
              DataStatePresenter(
                state: model.invoice,
                onData: (invoice) {
                  return AppBarPanel(title: invoice?.invoiceNo ?? "");
                },
              ),
              Expanded(
                child: ViewStatePresenter.noWrap(
                  viewState: model.invoice,
                  onError: (state) {
                    return ErrorStateWidget(state: state);
                  },
                  onData: (invoice) {
                    return ListView(
                      padding: const EdgeInsets.all(16.0),
                      children: [
                        InvoicePanel(invoice: invoice),
                      ],
                    );
                  },
                ),
              ),
              DataStatePresenter(
                state: model.invoice,
                onData: (invoice) {
                  return ActionButton(invoiceNo: invoice?.id ?? "");
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

class InvoicePanel extends StatelessWidget {
  const InvoicePanel({super.key, required this.invoice});

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BasicInfo(invoice: invoice),
        const SizedBox(height: 16.0),
        ProductPanel(inventories: invoice.inventories),
      ],
    );
  }
}

class BasicInfo extends StatelessWidget {
  const BasicInfo({super.key, required this.invoice});

  final Invoice invoice;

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
          Item(label: context.string(Label.invoice_text_total), value: "RM ${invoice.totalAmount}"),
          const SizedBox(height: 8.0),
          Row(
            children: [
              Expanded(child: Item(label: context.string(Label.invoice_text_updatedcredit), value: "RM ${invoice.updatedCredit.toString()}")),
              Expanded(child: Item(label: context.string(Label.invoice_text_paidamount), value: "RM ${invoice.paidAmount}")),
            ],
          ),
          const SizedBox(height: 8.0),
          Item(label: context.string(Label.invoice_text_invoicefor), value: invoice.to),
          const SizedBox(height: 8.0),
          if (invoice.issueOn != null) Item(label: context.string(Label.invoice_text_issueon), value: utils.dateTime.format(format: "dd-MM-yyyy HH:mm:ss", dateTime: invoice.issueOn)!),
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

class ProductPanel extends StatelessWidget {
  const ProductPanel({super.key, required this.inventories});

  final List<Inventory> inventories;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16.0),
          child: UIText.text(text: context.string(Label.invoice_text_products), textStyle: context.textStyle.regular.copyWith(fontSize: 18.0, color: context.color.primary)),
        ),
        const SizedBox(height: 8.0),
        Container(
          decoration: BoxDecoration(
            color: context.color.surface,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: context.color.primary),
                      ),
                      padding: const EdgeInsets.all(4.0),
                      child: UIText.text(text: "${inventories.elementAt(index).unit}x"),
                    ),
                    const SizedBox(width: 6.0),
                    UIText.text(text: inventories.elementAt(index).name),
                    const Spacer(),
                    UIText.text(text: "RM ${inventories.elementAt(index).totalPrice}"),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return Container(
                height: 1.0,
                width: double.infinity,
                color: context.color.border.withAlpha(50),
              );
            },
            itemCount: inventories.length,
          ),
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key, required this.invoiceNo});

  final String invoiceNo;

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
              name: context.string(Label.invoice_button_previewinvoice),
              onTap: () async {
                File? file = await model.getCustomerInvoiceFile(invoiceNo);
                if (file != null) {
                  router.pushNamed(
                    name: PageName.pdf_viewer.name,
                    arguments: PdfData(
                      title: context.string(Label.pdfview_text_title_invoice),
                      pdfFile: file,
                    ),
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }
}
