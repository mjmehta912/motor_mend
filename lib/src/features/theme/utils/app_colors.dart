import 'package:auto_parts/src/features/theme/app_theme_type.dart';
import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    this.secondary,
    this.primaryBg,
    this.darkBg,
    this.pureWhite,
    this.blueText,
    this.blackText,
    this.textColor,
    this.lightGreyText,
    this.darkGreyText,
    this.containerBg,
    this.error,
    this.iconButtonBg,
    this.redText,
  });

  factory AppColors.withThemeType(ThemeType type) {
    if (type == ThemeType.light) {
      return _lightThemeColors;
    } else {
      return _darkThemeColors;
    }
  }

  final Color primary;
  final Color? secondary;
  final Color? primaryBg;
  final Color? darkBg;
  final Color? pureWhite;
  final Color? blackText;
  final Color? blueText;
  final Color? textColor;
  final Color? lightGreyText;
  final Color? darkGreyText;
  final Color? containerBg;
  final Color? error;
  final Color? iconButtonBg;
  final Color? redText;

  @override
  AppColors copyWith({
    Color? primary,
    Color? secondary,
    Color? primaryBg,
    Color? pureWhite,
    Color? blueText,
    Color? blackText,
    Color? textColor,
    Color? lightGreyText,
    Color? darkGreyText,
    Color? containerBg,
    Color? error,
    Color? iconButtonBg,
    Color? redText,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      primaryBg: primaryBg ?? this.primaryBg,
      pureWhite: pureWhite ?? this.pureWhite,
      blueText: blueText ?? this.blueText,
      blackText: blackText ?? this.blackText,
      textColor: textColor ?? this.textColor,
      lightGreyText: lightGreyText ?? this.lightGreyText,
      darkGreyText: darkGreyText ?? this.darkGreyText,
      error: error ?? this.error,
      containerBg: containerBg ?? this.containerBg,
      iconButtonBg: iconButtonBg ?? this.iconButtonBg,
      redText: redText ?? this.redText,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }

    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t),
      primaryBg: Color.lerp(primaryBg, other.primaryBg, t),
      pureWhite: Color.lerp(pureWhite, other.pureWhite, t),
      blueText: Color.lerp(blueText, other.blueText, t),
      blackText: Color.lerp(blackText, other.blackText, t),
      textColor: Color.lerp(textColor, other.textColor, t),
      lightGreyText: Color.lerp(lightGreyText, other.lightGreyText, t),
      darkGreyText: Color.lerp(darkGreyText, other.darkGreyText, t),
      containerBg: Color.lerp(containerBg, other.containerBg, t),
      error: Color.lerp(error, other.error, t),
      iconButtonBg: Color.lerp(iconButtonBg, other.iconButtonBg, t),
      redText: Color.lerp(redText, other.redText, t),
    );
  }
}

const _lightThemeColors = AppColors(
  primary: Color.fromRGBO(65, 105, 225, 1),
  secondary: Color.fromRGBO(255, 215, 0, 1),
  primaryBg: Color.fromRGBO(255, 255, 255, 1),
  darkBg: Color.fromRGBO(10, 31, 68, 1),
  pureWhite: Color.fromRGBO(255, 255, 255, 1),
  blueText: Color.fromRGBO(33, 135, 255, 1),
  blackText: Color.fromRGBO(0, 0, 0, 1),
  textColor: Color.fromRGBO(0, 0, 0, 1),
  lightGreyText: Color.fromRGBO(192, 192, 192, 1),
  darkGreyText: Color.fromRGBO(140, 139, 138, 1),
  containerBg: Color.fromRGBO(255, 255, 255, 1),
  error: Colors.red,
  iconButtonBg: Color.fromRGBO(0, 0, 0, 0.3),
  redText: Color.fromRGBO(128, 0, 32, 1),
);

const _darkThemeColors = AppColors(
  primary: Color.fromRGBO(65, 105, 225, 1),
  secondary: Color.fromRGBO(255, 215, 0, 1),
  primaryBg: Color.fromRGBO(255, 255, 255, 1),
  darkBg: Color.fromRGBO(10, 31, 68, 1),
  pureWhite: Color.fromRGBO(255, 255, 255, 1),
  blueText: Color.fromRGBO(33, 135, 255, 1),
  blackText: Color.fromRGBO(0, 0, 0, 1),
  textColor: Color.fromRGBO(0, 0, 0, 1),
  lightGreyText: Color.fromRGBO(192, 192, 192, 1),
  darkGreyText: Color.fromRGBO(140, 139, 138, 1),
  containerBg: Color.fromRGBO(255, 255, 255, 1),
  error: Colors.red,
  iconButtonBg: Color.fromRGBO(0, 0, 0, 0.3),
  redText: Color.fromRGBO(128, 0, 32, 1),
);
