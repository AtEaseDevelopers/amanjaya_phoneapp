import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:flutter_one/extension/theme_extension.dart';
import 'package:flutter_one/ui/widget/button.dart';
import 'package:flutter_one/ui/widget/text.dart';
import 'package:flutter_one/utils/implementation/translation_impl.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  Widget getFlag(String langCode) {
    Map<String, String> mapper = {
      "en": "gb",
      "zh": "cn",
      "ms": "my",
    };

    if (mapper.containsKey(langCode)) {
      return CountryFlag.fromCountryCode(
        mapper[langCode]!,
        width: 16.0,
        height: 16.0,
        shape: Circle(),
      );
    }

    return Container();
  }

  String getName(String langCode) {
    Map<String, String> mapper = {
      "en": "English",
      "zh": "中文",
      "ms": "B.M.",
    };

    if (mapper.containsKey(langCode)) {
      return mapper[langCode]!;
    }

    return langCode;
  }

  void toggleLanguage(BuildContext context, List<Locale> supports, Locale current) {
    int index = supports.indexWhere((e) => current.languageCode == e.languageCode);
    index++;
    if (index >= supports.length) {
      index = 0;
    }
    utils.translation.changeLocale(context, supports[index]);
  }

  @override
  Widget build(BuildContext context) {
    return TranslationScope(
      child: (supports, current) {
        if (supports.length == 1) {
          return Container();
        }
        return UIButton.transparent(
          onTap: () {
            toggleLanguage(context, supports, current);
          },
          padding: EdgeInsets.zero,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24.0),
              border: Border.all(color: context.color.border),
              color: context.color.surface,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                getFlag(current.languageCode),
                const SizedBox(width: 4.0),
                UIText.text(
                  text: getName(current.languageCode).toUpperCase(),
                  textStyle: context.textStyle.medium.copyWith(fontSize: 12.0),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
