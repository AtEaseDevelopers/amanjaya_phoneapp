import 'package:flutter/material.dart';
import 'package:flutter_one/themes/color.dart';
import 'package:flutter_one/themes/dimens.dart';
import 'package:flutter_one/themes/font.dart';
import 'package:flutter_one/themes/font_size.dart';
import 'package:flutter_one/themes/image.dart';
import 'package:flutter_one/themes/text_style.dart';
import 'package:flutter_one/themes/theme.dart';

UIDimens dimens = UIDimens();

UIImage image = UIImage();

UIColor color = UIColor(
  primary: const Color(0xFFC98757),
  onPrimary: Colors.white,
  secondary: const Color(0xFFD9A47E),
  onSecondary: Colors.white,
  surface: const Color(0xFFFFFBF8),
  onSurface: const Color(0xFF7A5643),
  background: const Color(0xFFF6F1EC),
  onBackground: const Color(0xFF8D6248),
  divider: const Color(0xFFE6D6CC),
  cursor: const Color(0xFFC98757),
  text: const Color(0xFF8A5E44),
  error: const Color(0xFFB00020),
  onError: Colors.white,
  border: const Color(0xFFE2CFC1),
  link: const Color(0xFFC98757),
  hint: const Color(0xFFC9A995),
);

UITextStyle textStyle = UITextStyle(color.text, color.hint);

UIFont font = UIFont();

UIFontSize fontSize = UIFontSize();

UITheme themeAmanjaya = UITheme(
  id: 2,
  brightness: Brightness.light,
  dimens: dimens,
  image: image,
  color: color,
  textStyle: textStyle,
  font: font,
  fontSize: fontSize,
);
