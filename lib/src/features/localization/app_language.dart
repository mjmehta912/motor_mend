// ignore_for_file: use_setters_to_change_properties

import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'app_language.g.dart';

enum Language {
  english(name: 'English', code: 'en'),
  hebrew(name: 'Hebrew', code: 'he');

  const Language({required this.name, required this.code});

  final String name;
  final String code;
}

@riverpod
class AppLanguageProvider extends _$AppLanguageProvider {
  @override
  Language build() {
    return Language.hebrew;
  }

  void changeLang(Language lang) {
    state = lang;
  }
}
