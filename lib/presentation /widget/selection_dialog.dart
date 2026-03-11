import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/extension/translation_extension.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/ui/widget/to_review/textfield.dart';
import 'package:ice/label.dart';
import 'package:ice/presentation%20/page/delivery_screen.dart';

class SelectionDialog<T> extends StatefulWidget {
  const SelectionDialog({super.key, required this.builder, required this.items, required this.onSelected, required this.filterKeyword});

  final List<T> items;
  final Widget Function(T) builder;
  final Function(T) onSelected;
  final String Function(T) filterKeyword;

  @override
  State<SelectionDialog<T>> createState() => _SelectionDialogState();
}

class _SelectionDialogState<T> extends State<SelectionDialog<T>> {
  final TextEditingController _searchCtrl = TextEditingController();

  List<T> filteredList = [];

  @override
  void initState() {
    super.initState();
    filteredList = widget.items;
  }

  void onTextChanged(String text) {
    setState(() {
      filteredList = widget.items.where((e) => widget.filterKeyword(e).toLowerCase().contains(text.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.color.background,
      height: utils.screen.screenHeight - utils.screen.statusBarHeight,
      padding: const EdgeInsets.symmetric(vertical: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: UITextField.general(
              onChanged: (text) {
                onTextChanged(text);
              },
              controller: _searchCtrl,
              enabledInputBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: Colors.transparent)),
              focusedInputBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: context.color.primary)),
              backgroundColor: context.color.surface,
              contentPadding: const EdgeInsets.all(16.0),
              prefixWidget: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Icon(Icons.search),
              ),
              hint: context.string(Label.selection_text_hint_search),
              hintTextStyle: context.textStyle.light,
            ),
          ),
          const SizedBox(height: 16.0),
          Expanded(
            child: ListView.separated(
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return UIButton.transparent(
                    padding: EdgeInsets.zero,
                    onTap: () {
                      widget.onSelected(filteredList.elementAt(index));
                      utils.navigation.back(context);
                    },
                    child: widget.builder(filteredList.elementAt(index)),
                  );
                },
                separatorBuilder: (context, index) {
                  return Container(
                    height: 0.5,
                    width: double.infinity,
                    color: context.color.border.withAlpha(50),
                  );
                },
                itemCount: filteredList.length),
          ),
          Container(
            margin: const EdgeInsets.all(16.0),
            child: UIButton.border(
              padding: const EdgeInsets.all(16.0),
              onTap: () {
                utils.navigation.back(context);
              },
              radius: BorderRadius.circular(50.0),
              child: UIText.text(
                text: context.string(Label.selection_button_cancel),
                textStyle: context.textStyle.regular.copyWith(color: context.color.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SelectionItem extends StatelessWidget {
  const SelectionItem({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          UIText.text(text: name),
        ],
      ),
    );
  }
}
