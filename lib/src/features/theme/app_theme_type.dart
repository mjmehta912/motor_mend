// ignore_for_file: use_setters_to_change_properties

import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'app_theme_type.g.dart';

enum ThemeType {
  light,
  dark;
}

@riverpod
class AppThemeTypeProvider extends _$AppThemeTypeProvider {
  @override
  ThemeType build() {
    return ThemeType.light;
  }

  void changeThemeType(ThemeType type) {
    state = type;
  }
}
