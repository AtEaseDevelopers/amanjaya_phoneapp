import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/keyboard.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/company.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';

class CustomerPayCreditPage extends StatefulWidget {
  const CustomerPayCreditPage({super.key, required this.company});

  final Company company;

  @override
  State<CustomerPayCreditPage> createState() => _CustomerPayCreditPageState();
}

class _CustomerPayCreditPageState extends State<CustomerPayCreditPage> {
  // Hold a single instance to avoid rebuild-fetch loops
  final PayCreditViewModel _payCreditViewModel = PayCreditViewModel();
  final CurrencyTextEditingController controller = CurrencyTextEditingController(Decimal.value(0));
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return UIProvider<PayCreditViewModel>(
      viewModel: _payCreditViewModel,
      child: (model) {
        return CreditNoteScope(
          onBindReady: (creditModel) async {
           creditModel.getCompanyDetails();
          },
          child: (creditModel) => UIKeyboard(
            child: Scaffold(
              body: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          AppBarPanel(title: "Pay Credit"),
                          SummaryPanel(company: widget.company),
                          PaymentInfoPanel(controller: controller),
                        ],
                      ),
                    ),
                  ),
                  // Fixed footer with action button
                  CreditNoteScope(
                    child: (creditModel2) {
                      return ActionButton(
                        onConfirm: () async {
                          Result result = await creditModel2.payCredit(
                            widget.company,
                            controller.decimal,
                            PaymentMethod.cash,
                            ""
                          );
                          if (result.isSuccess) {
                            utils.navigation.pushNamed(
                              context,
                              name: PageName.customer_credit_paid.name,
                              arguments: result,
                            );
                          }
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class SummaryPanel extends StatelessWidget {
  const SummaryPanel({super.key, required this.company});

  final Company company;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.color.surface,
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          UIText.text(text: context.string(Label.paycredit_text_total)),
          UIText.text(
            text: company.credit.toString(),
            textStyle: context.textStyle.medium.copyWith(color: context.color.primary, fontSize: 18.0),
          ),
        ],
      ),
    );
  }
}

class PaymentInfoPanel extends StatelessWidget {
  const PaymentInfoPanel({super.key, required this.controller});

  final CurrencyTextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16.0, 32.0, 16.0, 16.0),
          child: UIText.text(
            text: context.string(Label.paycredit_text_paymentdetails),
            textStyle: context.textStyle.bold,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16.0),
          color: context.color.surface,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIText.text(text: context.string(Label.paycredit_text_paidamount)),
              const SizedBox(height: 8.0),
              UITextField.currency(
                currencyController: controller,
                enabledInputBorder: OutlineInputBorder(borderSide: BorderSide(color: context.color.border)),
                focusedInputBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: context.color.primary),
                ),
                contentPadding: const EdgeInsets.all(12.0),
              ),
            ],
          ),
        )
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key, required this.onConfirm});

  final Function onConfirm;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      color: context.color.surface,
      child: BottomSafeArea(
        child: Row(
          children: [
            Expanded(
              child: UIButton.border(
                padding: const EdgeInsets.all(16.0),
                onTap: () {
                  utils.navigation.back(context);
                },
                radius: BorderRadius.circular(50.0),
                child: UIText.text(
                  text: context.string(Label.paycredit_button_cancel),
                  textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                ),
              ),
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: CustomButton(
                name: context.string(Label.paycredit_button_confirm),
                onTap: onConfirm,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PayCreditViewModel extends ViewModel {
  // Reserved for future expansion.
}
