import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/dependency/route_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/state/widget/consumer.dart';
import 'package:flutter_one/state/widget/provider.dart';
import 'package:flutter_one/ui/dialog/button_dialog.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:ice/ice_app.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/pdf_preview_page.dart';
import 'package:ice/presentation%20/widget/appbar_panel.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';
import 'package:ice/viewmodel/return_viewmodel.dart';

class ReturnSummaryPage extends StatelessWidget {
  const ReturnSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBarPanel(title: context.string(Label.return_text_title)),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const ReturnSummaryPanel(),
                const SizedBox(height: 16.0),
                const ReturnDetailsPanel(),
              ],
            ),
          ),
          const ReturnActionPanel(),
        ],
      ),
    );
  }
}

class ReturnSummaryPanel extends StatelessWidget {
  const ReturnSummaryPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIConsumer<ReturnViewModel>(
      builder: (context, model) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  UIText.text(text: context.string(Label.return_text_summary), textStyle: context.textStyle.bold),
                  UIButton.transparent(
                    onTap: () {
                      utils.navigation.back(context);
                    },
                    child: UIText.text(
                      text: context.string(Label.return_button_edit),
                      textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: context.color.surface,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                children: [
                  ...model.selectedInventories.map(
                    (e) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                      child: Row(
                        children: [
                          Container(
                            width: 36.0,
                            height: 36.0,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border.all(color: context.color.border),
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            child: UIText.text(text: "${e.unit.amount.toInt()}x"),
                          ),
                          const SizedBox(width: 12.0),
                          Expanded(
                            child: UIText.text(text: e.name, textStyle: context.textStyle.regular),
                          ),
                          UIText.text(text: "RM ${e.totalPrice}", textStyle: context.textStyle.regular),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 1.0,
                    color: context.color.border.withAlpha(50),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        UIText.text(text: context.string(Label.return_text_total), textStyle: context.textStyle.bold),
                        UIText.text(text: "RM ${model.totalReturn}", textStyle: context.textStyle.bold),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class ReturnDetailsPanel extends StatelessWidget {
  const ReturnDetailsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIConsumer<ReturnViewModel>(
      builder: (context, model) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              alignment: Alignment.centerLeft,
              child: UIText.text(text: context.string(Label.return_text_details), textStyle: context.textStyle.bold),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: context.color.surface,
                borderRadius: BorderRadius.circular(8.0),
              ),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.tag, color: context.color.primary),
                      const SizedBox(width: 8.0),
                      UIText.text(text: context.string(Label.return_text_credit), textStyle: context.textStyle.regular),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UIText.text(text: context.string(Label.return_text_totalreturn), textStyle: context.textStyle.regular),
                      UIText.text(text: "RM ${model.totalReturn}", textStyle: context.textStyle.regular),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  UIText.text(text: context.string(Label.return_text_remarks), textStyle: context.textStyle.regular),
                  const SizedBox(height: 8.0),
                  UITextField.general(
                    controller: model.remarkCtrl,
                    contentPadding: const EdgeInsets.all(12.0),
                    maxLines: 4,
                    enabledInputBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: context.color.border),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    focusedInputBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: context.color.primary),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class ReturnActionPanel extends StatelessWidget {
  const ReturnActionPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return UIConsumer<ReturnViewModel>(
      builder: (context, model) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Row(
            children: [
              Expanded(
                child: UIButton.border(
                  padding: const EdgeInsets.all(16.0),
                  radius: BorderRadius.circular(50.0),
                  onTap: () {
                    utils.navigation.back(context);
                  },
                  child: UIText.text(
                    text: context.string(Label.return_button_cancel),
                    textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
                  ),
                ),
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: UIProvider<PdfFileViewModel>(
                  viewModel: PdfFileViewModel(),
                  child: (pdfModel) {
                    return CustomButton(
                      name: context.string(Label.return_button_confirm),
                      onTap: () async {
                        final result = await model.submitReturn();
                        if (result.isSuccess) {
                          if (result.data != null && result.data!.isNotEmpty) {
                            final file = await pdfModel.getCustomerReturnFile(result.data!);
                            if (file == null) {
                              utils.dialog.showDialogWithChild(
                                child: UIDialog.singleButton(
                                  message: context.string(Label.return_text_success),
                                  action: context.string(Label.return_button_ok),
                                  onAction: () {
                                    if (utils.navigation.canBack(context)) {
                                      utils.navigation.back(context);
                                    }
                                    if (utils.navigation.canBack(context)) {
                                      utils.navigation.back(context);
                                    }
                                  },
                                ),
                              );
                              return;
                            }

                            await router.pushNamed(
                              name: PageName.pdf_viewer.name,
                              arguments: PdfData(
                                title: context.string(Label.pdfview_text_title_receipt),
                                pdfFile: file,
                              ),
                            );
                          } else {
                            utils.dialog.showDialogWithChild(
                              child: UIDialog.singleButton(
                                message: context.string(Label.return_text_success),
                                action: context.string(Label.return_button_ok),
                                onAction: () {
                                  if (utils.navigation.canBack(context)) {
                                    utils.navigation.back(context);
                                  }
                                  if (utils.navigation.canBack(context)) {
                                    utils.navigation.back(context);
                                  }
                                },
                              ),
                            );
                            return;
                          }

                          if (utils.navigation.canBack(context)) {
                            utils.navigation.back(context);
                          }
                          if (utils.navigation.canBack(context)) {
                            utils.navigation.back(context);
                          }
                        } else if (result.message.isNotEmpty) {
                          utils.toast.short(message: result.message);
                        }
                      },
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
