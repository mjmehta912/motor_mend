// ignore_for_file: use_setters_to_change_properties, deprecated_member_use

import 'package:auto_parts/src/features/theme/app_theme_type.dart';
import 'package:auto_parts/src/features/theme/utils/app_colors.dart';
import 'package:auto_parts/src/features/theme/utils/app_ui_utils.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_theme.g.dart';

class AppTheme {
  static ThemeData getTheme(ThemeType type) {
    final colors = AppColors.withThemeType(type);
    final uiUtils = AppUiUtils.primary();
    final fontFamily = uiUtils.fontFamily;
    final secondaryFontFamily = uiUtils.secondaryFontFamily;

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: colors.primaryBg,
      extensions: [
        colors,
        uiUtils,
      ],
      fontFamily: fontFamily,
      bottomSheetTheme: BottomSheetThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(uiUtils.bottomSheetBorderRadius),
          ),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedLabelStyle: TextStyle(
          fontFamily: fontFamily,
          color: colors.pureWhite,
          fontWeight: FontWeight.w700,
        ),
      ),
      colorScheme: ColorScheme.light(
        primary: colors.primary,
        onPrimary: colors.pureWhite!,
        tertiary: colors.primary.withOpacity(0.1),
      ),
      cardTheme: CardThemeData(
        color: colors.primary.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(uiUtils.borderRadius),
        ),
        margin: EdgeInsets.zero,
        elevation: uiUtils.cardElevation,
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(
          color: colors.textColor,
          fontSize: 24,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: TextStyle(
          color: colors.textColor,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: TextStyle(
          color: colors.textColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: colors.textColor,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: colors.textColor,
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: colors.textColor,
          fontSize: 12,
        ),
      ),
      appBarTheme: AppBarTheme(
        // centerTitle: true,
        // backgroundColor: colors.primary,
        foregroundColor: colors.textColor,
        actionsIconTheme: IconThemeData(
          color: colors.textColor,
        ),
        titleTextStyle: TextStyle(
          fontFamily: secondaryFontFamily,
          color: colors.textColor,
          fontSize: 24,
          fontWeight: FontWeight.w700,
        ),
        scrolledUnderElevation: 0,
        // systemOverlayStyle: SystemUiOverlayStyle(
        //   statusBarColor: colors.primary,
        // ),
      ),
      iconTheme: IconThemeData(
        color: colors.textColor,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: colors.textColor,
          // backgroundColor: colors.textColor,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shadowColor: colors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(uiUtils.borderRadius),
          ),
          minimumSize: Size.zero,
          padding: const EdgeInsets.symmetric(
            horizontal: 40,
            vertical: 12,
          ),
          backgroundColor: colors.secondary,
          foregroundColor: colors.textColor,
          textStyle: TextStyle(
            fontFamily: secondaryFontFamily,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(uiUtils.borderRadius),
          ),
          foregroundColor: colors.textColor,
          textStyle: TextStyle(
            color: colors.textColor,
            fontSize: 16,
            decoration: TextDecoration.underline,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: colors.primaryBg,
        filled: true,
        // isDense: true,
        hintStyle: TextStyle(
          fontFamily: fontFamily,
          color: colors.lightGreyText,
          fontWeight: FontWeight.w500,
        ),
        floatingLabelStyle: TextStyle(
          fontFamily: fontFamily,
          color: colors.primary,
        ),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          color: colors.textColor,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(uiUtils.borderRadius),
          borderSide: BorderSide(
            color: colors.textColor!,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(uiUtils.borderRadius),
          borderSide: BorderSide(
            color: colors.textColor!,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(uiUtils.borderRadius),
          borderSide: BorderSide(
            color: colors.primary,
          ),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        side: BorderSide(
          color: colors.textColor!,
        ),
      ),
    );
  }
}

@riverpod
class AppThemeProvider extends _$AppThemeProvider {
  @override
  ThemeData build() {
    final themeType = ref.watch(appThemeTypeProvider);

    return AppTheme.getTheme(themeType);
  }
}
