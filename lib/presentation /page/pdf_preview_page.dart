import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/service_manager.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/viewmodel.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/pdf_view.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:ice/extension/service_extension.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/bottom_safearea.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';

class PdfData {
  final String title;
  final File pdfFile;

  PdfData({required this.title, required this.pdfFile});
}

class PdfPreviewPage extends StatelessWidget {
  const PdfPreviewPage({super.key, required this.pdfData});

  final PdfData pdfData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(
            title: pdfData.title,
            action: UIButton.transparent(
              onTap: () {
                utils.share.file(pdfData.pdfFile, "");
              },
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Icon(
                Icons.print,
                color: context.color.primary,
              ),
            ),
          ),
          Expanded(
            child: UIPdfView.file(
              filePath: pdfData.pdfFile.path,
            ),
          ),
          ActionButton(pdfData: pdfData),
        ],
      ),
    );
  }
}


class ActionButton extends StatelessWidget {
  const ActionButton({super.key, required this.pdfData});

  final PdfData pdfData;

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
                  text: context.string(Label.pdfview_button_close),
                  textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                ),
              ),
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: CustomButton(
                name: context.string(Label.pdfview_button_print),
                onTap: () async {
                  utils.share.file(pdfData.pdfFile, "");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PdfFileViewModel extends ViewModel {
  Future<File?> getCustomerDeliveryOrderFile(String orderId) async {
    try {
      isBusy(true);
      File doFile = await services.company.getDeliveryOrderFileById(orderId);
      isBusy(false);

      return doFile;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return null;
  }

  Future<File?> getCustomerPaymentFile(String paymentId) async {
    try {
      isBusy(true);
      File paymentFile = await services.company.getPaymentFileById(paymentId);
      isBusy(false);

      return paymentFile;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return null;
  }

  Future<File?> getCustomerInvoiceFile(String invoiceId) async {
    try {
      isBusy(true);
      File invoiceFile = await services.company.getInvoiceFileById(invoiceId);
      isBusy(false);

      return invoiceFile;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return null;
  }

  Future<File?> getCustomerReturnFile(String returnId) async {
    try {
      isBusy(true);
      File returnFile = await services.delivery.getReturnFileById(returnId);
      isBusy(false);

      return returnFile;
    } catch (error) {
      isBusy(false);
      utils.httpError.handleError(error);
    }

    return null;
  }
}
