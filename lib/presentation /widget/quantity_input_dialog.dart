import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/model/decimal.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/widget/custom_button.dart';

class QuantityInputDialog extends StatefulWidget {
  const QuantityInputDialog({
    super.key,
    required this.title,
    required this.maxQuantity,
    required this.initialQty,
    required this.confirmButtonText,
    required this.onConfirm,
  });

  final String title;
  final int maxQuantity;
  final Decimal initialQty;
  final String confirmButtonText;
  final Function(Decimal) onConfirm;

  @override
  State<QuantityInputDialog> createState() => _QuantityInputDialogState();
}

class _QuantityInputDialogState extends State<QuantityInputDialog> {
  final TextEditingController controller = TextEditingController();
  int remaining = 0;

  @override
  void initState() {
    super.initState();
    controller.text = widget.initialQty.amount.toInt().toString();
    remaining = widget.maxQuantity - int.tryParse(controller.text)!.clamp(0, widget.maxQuantity);
  }

  void onTapConfirm() {
    final int entered = int.tryParse(controller.text) ?? 0;
    if (entered > widget.maxQuantity) {
      utils.toast.short(message: context.string(Label.neworder_toast_exceedsproductquantity));
      return;
    }
    widget.onConfirm(Decimal.value(entered, decimal: 0));
    utils.navigation.back(context);
  }

  void addOne() {
    int quantity = int.tryParse(controller.text) ?? 0;
    quantity = quantity + 1;
    if (quantity > widget.maxQuantity) return;
    controller.text = quantity.toString();
    remaining = widget.maxQuantity - quantity;
    setState(() {});
  }

  void minusOne() {
    int quantity = int.tryParse(controller.text) ?? 0;
    quantity = quantity - 1;
    if (quantity < 0) return;
    controller.text = quantity.toString();
    remaining = widget.maxQuantity - quantity;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: context.color.surface,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            UIText.text(
              text: widget.title,
              textStyle: context.textStyle.bold.copyWith(color: context.color.primary),
            ),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UIButton.solid(
                  colorPrimary: context.color.primary.withAlpha(150),
                  onTap: () {
                    minusOne();
                  },
                  padding: const EdgeInsets.all(8.0),
                  radius: BorderRadius.circular(50.0),
                  child: Icon(
                    Icons.exposure_minus_1,
                    color: context.color.onPrimary,
                  ),
                ),
                const SizedBox(width: 16.0),
                SizedBox(
                  width: 86.0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.withAlpha(50),
                    ),
                    child: UITextField.general(
                      controller: controller,
                      enabledInputBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent), borderRadius: BorderRadius.circular(5.0)),
                      focusedInputBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.transparent), borderRadius: BorderRadius.circular(5.0)),
                      backgroundColor: Colors.grey.withAlpha(50),
                      contentPadding: const EdgeInsets.all(16.0),
                      maxLines: 1,
                      inputType: TextInputType.number,
                      formatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (value) {
                        int v = int.tryParse(value) ?? 0;
                        if (v > widget.maxQuantity) {
                          v = widget.maxQuantity;
                          controller.text = v.toString();
                          controller.selection = TextSelection.fromPosition(TextPosition(offset: controller.text.length));
                        }
                        remaining = widget.maxQuantity - v;
                        setState(() {});
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),
                UIButton.solid(
                  onTap: () {
                    addOne();
                  },
                  padding: const EdgeInsets.all(8.0),
                  radius: BorderRadius.circular(50.0),
                  child: Icon(
                    Icons.plus_one,
                    color: context.color.onPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            UIText.text(
              text: context.string(Label.inventory_text_remainingbalance, [Decimal.value(remaining, decimal: 0).toString()]),
              textStyle: context.textStyle.light,
            ),
            const SizedBox(height: 24.0),
            CustomButton(
              name: widget.confirmButtonText,
              onTap: onTapConfirm,
            ),
            const SizedBox(height: 16.0),
            UIButton.border(
              padding: const EdgeInsets.all(16.0),
              onTap: () {
                utils.navigation.back(context);
              },
              radius: BorderRadius.circular(50.0),
              child: UIText.text(
                text: context.string(Label.neworder_dialog_button_cancel),
                textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


