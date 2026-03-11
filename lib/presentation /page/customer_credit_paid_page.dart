import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/pdf_preview_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/success_logo.dart';

class CustomerCreditPaidPage extends StatelessWidget {
  const CustomerCreditPaidPage({super.key, required this.result});

  final Result<PaymentResult> result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.paycreditack_text_title)),
          SuccessLogo(),
          const SizedBox(height: 24.0),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: UIText.text(
              text: result.message,
              textAlign: TextAlign.center,
            ),
          ),
            // Show QR code for E-wallet or Online Banking after the message
                if (result.data?.method == PaymentMethod.ewallet || result.data?.method == PaymentMethod.online)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Image.asset(
                        'assets/images/qrcode.jpg',
                        fit: BoxFit.contain,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                  ),
                if (!(result.data?.method == PaymentMethod.ewallet || result.data?.method == PaymentMethod.online))
                  const Spacer(),
          ActionButton(result: result.data),
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({super.key, required this.result});

  final PaymentResult? result;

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
                  utils.navigation.goNamed(context, name: PageName.customer_credit_list.name);
                },
                radius: BorderRadius.circular(50.0),
                child: UIText.text(
                  text: context.string(Label.paycreditack_button_done),
                  textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                ),
              ),
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: UIProvider<PdfFileViewModel>(
                viewModel: PdfFileViewModel(),
                child: (model) {
                  return CustomButton(
                    name: context.string(Label.paycreditack_button_receipt),
                    onTap: () async {
                      File? file = await model.getCustomerPaymentFile(result?.receiptNo ?? "");
                      if (file != null) {
                        await router.pushNamed(name: PageName.pdf_viewer.name, arguments: PdfData(title: context.string(Label.pdfview_text_title_payment), pdfFile: file));
                        utils.navigation.goNamed(context, name: PageName.customer_credit_list.name);
                      }
                    },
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
