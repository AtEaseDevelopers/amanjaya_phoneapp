import 'package:flutter_one/nosql_database.dart';

class Translation {
  final String code;
  final int version;
  final Map<String, String> translation;

  Translation({required this.code, required this.version, required this.translation});
}

class TranslationDb extends NoSqlDatabase<Translation> {
  TranslationDb({super.pathName = "v7", super.dbName = "translation"});

  @override
  Translation? fromJson(Map json) {
    Map<String, String> translation = {};
    for (var e in json["translation"].keys) {
      translation.addAll({e: json["translation"][e]});
    }

    return Translation(
      code: json["code"],
      version: json["version"],
      translation: translation,
    );
  }

  @override
  String? getId(Translation item) {
    return item.code;
  }

  @override
  Map<String, dynamic>? toJson(Translation item) {
    return {
      "code": item.code,
      "version": item.version,
      "translation": item.translation,
    };
  }
}
