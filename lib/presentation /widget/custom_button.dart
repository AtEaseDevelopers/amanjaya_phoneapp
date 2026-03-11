import 'package:flutter/material.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';

class CustomButton extends StatelessWidget {
  final String name;
  final Function onTap;
  final Color? color;
  final double? radius;

  const CustomButton({super.key, required this.name, this.color, required this.onTap, this.radius});

  @override
  Widget build(BuildContext context) {
    return UIButton.solid(
      padding: const EdgeInsets.all(16.0),
      colorPrimary: color ?? context.color.primary,
      onTap: onTap,
      radius: BorderRadius.circular(radius ?? 50.0),
      child: UIText.autoSize(
        text: name,
        minFontSize: 14.0,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textStyle: context.textStyle.regular.copyWith(color: context.color.onPrimary),
      ),
    );
  }
}
