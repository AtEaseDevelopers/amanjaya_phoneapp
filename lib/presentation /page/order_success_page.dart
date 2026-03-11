import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/domain/enum/app_type.dart';
import 'package:ice/domain/enum/payment_method.dart';
import 'package:ice/domain/model/payment_result.dart';
import 'package:ice/domain/model/result.dart';
import 'package:ice/extension/utility_extension.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/pdf_preview_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/presentation%20/widget/success_logo.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key, required this.result});

  final Result<PaymentResult> result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(hasBack: false, title: context.string(Label.ordersuccess_text_title)),
          Expanded(
            child: Column(
              children: [
                SuccessLogo(),
                Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: UIText.text(
                    text: context.string(result.message),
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
                ActionButton(
                  result: result.data,
                ),
              ],
            ),
          )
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
      child: Row(
        children: [
          Expanded(
            child: UIButton.border(
              padding: const EdgeInsets.all(16.0),
              onTap: () {
                router.goNamed(name: PageName.dashboard.name);
              },
              radius: BorderRadius.circular(50.0),
              child: UIText.text(
                text: context.string(Label.ordersuccess_button_close),
                textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
              ),
            ),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: UIProvider<PdfFileViewModel>(
              viewModel: PdfFileViewModel(),
              child: (model) {
                if (utils.environment.isOneOfTheApp([AppType.atube])) {
                  return CustomButton(
                    name: result?.method == PaymentMethod.credit ? context.string(Label.ordersuccess_button_deliveryorder) : context.string(Label.ordersuccess_button_receipt),
                    onTap: () async {
                      if (result?.method == PaymentMethod.credit) {
                        File? file = await model.getCustomerDeliveryOrderFile(result?.receiptNo ?? "");
                        if (file != null) {
                          await router.pushNamed(name: PageName.pdf_viewer.name, arguments: PdfData(title: context.string(Label.pdfview_text_title_deliveryorder), pdfFile: file));
                          router.goNamed(name: PageName.dashboard.name);
                        }
                      } else {
                        File? file = await model.getCustomerInvoiceFile(result?.receiptNo ?? "");
                        if (file != null) {
                          await router.pushNamed(name: PageName.pdf_viewer.name, arguments: PdfData(title: context.string(Label.pdfview_text_title_receipt), pdfFile: file));
                          router.goNamed(name: PageName.dashboard.name);
                        }
                      }
                    },
                  );
                }

                return CustomButton(
                  name: context.string(Label.ordersuccess_button_receipt),
                  onTap: () async {
                    File? file = await model.getCustomerInvoiceFile(result?.receiptNo ?? "");
                    if (file != null) {
                      await router.pushNamed(name: PageName.pdf_viewer.name, arguments: PdfData(title: context.string(Label.pdfview_text_title_receipt), pdfFile: file));
                      router.goNamed(name: PageName.dashboard.name);
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
