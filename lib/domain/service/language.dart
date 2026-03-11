import 'package:flutter/material.dart';
import 'package:ice/domain/model/language.dart';

abstract class ILanguage {
  Future<List<Language>> getSupportedLanguages();

  Future<Map<String, String>> getTranslationByLocale(Locale locale);
}
