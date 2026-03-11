import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/presenter/view_state_presenter.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/customer_credit_list_page.dart';
import 'package:ice/presentation%20/page/customer_info_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/viewmodel/credit_note_viewmodel.dart';

class CustomerCreditInfoPage extends StatelessWidget {
  const CustomerCreditInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.customerinfo_text_title)),
          Expanded(child: CustomerPanel()),
          ActionButton(),
        ],
      ),
    );
  }
}

class CustomerPanel extends StatelessWidget {
  const CustomerPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return CreditNoteScope(
      child: (model) {
        return ViewStatePresenter.noWrap(
          viewState: model.selectedCompany,
          onData: (company) {
            return CustomerInfoPanel(company: company);
          },
        );
      },
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CreditNoteScope(
      child: (model) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          color: context.color.surface,
          child: BottomSafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: UIButton.border(
                        padding: const EdgeInsets.all(16.0),
                        onTap: () {
                          utils.navigation.pushNamed(context, name: PageName.customer_pay_credit.name, arguments: model.selectedCompany.data);
                        },
                        radius: BorderRadius.circular(50.0),
                        child: UIText.text(
                          text: context.string(Label.customerinfo_button_paycredit),
                          textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: CustomButton(
                        name: context.string(Label.customerinfo_button_viewhistory),
                        onTap: () {
                          utils.navigation.pushNamed(context, name: PageName.customer_credit_invoice_list.name);
                        },
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
