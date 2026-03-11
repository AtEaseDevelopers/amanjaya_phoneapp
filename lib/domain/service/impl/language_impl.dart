import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/domain/database/translation_db.dart';
import 'package:ice/domain/model/language.dart';
import 'package:ice/domain/service/language.dart';
import 'package:ice/entity/get_language_entity.dart';
import 'package:ice/entity/get_supported_language_entity.dart';

class LanguageImpl extends ILanguage {
  @override
  Future<List<Language>> getSupportedLanguages() async {
    List<Language> supported = [];

    try {
      GetSupportedLanguageEntity entity = GetSupportedLanguageEntity();
      List<GetSupportedLanguageResponse> response = await entity.execute(null);

      supported = response
          .map(
            (e) => Language(
              version: e.version ?? 1,
              code: e.code ?? "",
              name: e.language ?? "",
            ),
          )
          .toList();
    } catch (error) {
      supported = [Language(version: 1, code: "en", name: "English")];
    }

    await _initialize(supported);
    return supported;
  }

  Future<bool> _initialize(List<Language> supported) async {
    TranslationDb db = TranslationDb();
    await db.openDatabase();

    for (var e in supported) {
      bool hasItem = await db.hasItem(e.code);

      String json = await utils.assets.readFileFromAssets(assetFilePath: "assets/translation/${e.code}.json");
      Map<String, dynamic> assets = jsonDecode(json);
      Map<String, String> assetTranslation = {};

      int assetVersion = assets["version"];
      for (var e in assets["translation"].keys) {
        assetTranslation.addAll({e: assets["translation"][e]});
      }

      if (!hasItem) {
        Translation translated = Translation(code: e.code, version: assetVersion, translation: assetTranslation);
        await db.createItem(item: translated);
      } else {
        Translation dbTrans = (await db.readItem(e.code))!;
        int dbVersion = dbTrans.version;
        if (assetVersion > dbVersion) {
          Translation translated = Translation(code: e.code, version: assetVersion, translation: assetTranslation);
          await db.updateItem(item: translated);
        }
      }
    }

    for (var e in supported) {
      await _update(e.code, e.version);
    }

    return true;
  }

  Future<bool> _update(String code, int remoteVersion) async {
    try {
      TranslationDb db = TranslationDb();
      await db.openDatabase();

      if (await db.hasItem(code)) {
        int localVersion = (await db.readItem(code))?.version ?? 0;
        if (remoteVersion > localVersion) {
          GetLanguageEntity entity = GetLanguageEntity();
          Map<String, dynamic> remote = await entity.execute(GetLanguageRequest(code: code));
          Map<String, String> translation = {};

          for (var e in remote["translation"].keys) {
            translation.addAll({e: remote["translation"][e]});
          }
          await db.updateItem(item: Translation(code: code, version: remote["version"], translation: translation));
        }
      }
    } catch (error) {
      //
    }

    return true;
  }

  @override
  Future<Map<String, String>> getTranslationByLocale(Locale locale) async {
    TranslationDb db = TranslationDb();
    await db.openDatabase();

    bool hasLocale = await db.hasItem(locale.languageCode);
    if (hasLocale) {
      Translation? translation = await db.readItem(locale.languageCode);
      if (translation != null) {
        return translation.translation;
      }
    }

    return {};
  }
}
