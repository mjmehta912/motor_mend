import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppUiUtils extends ThemeExtension<AppUiUtils> {
  const AppUiUtils({
    required this.borderRadius,
    required this.cardElevation,
    required this.bottomSheetBorderRadius,
    required this.fontFamily,
    required this.secondaryFontFamily,
  });

  factory AppUiUtils.primary() {
    return AppUiUtils(
      borderRadius: 8,
      cardElevation: 3,
      bottomSheetBorderRadius: 24,
      fontFamily: GoogleFonts.inter().fontFamily,
      secondaryFontFamily: GoogleFonts.raleway().fontFamily,
    );
  }

  final double borderRadius;
  final double cardElevation;
  final double bottomSheetBorderRadius;
  final String? fontFamily;
  final String? secondaryFontFamily;

  @override
  AppUiUtils copyWith({
    double? borderRadius,
    double? cardElevation,
    double? bottomSheetBorderRadius,
    String? fontFamily,
    String? secondaryFontFamily,
  }) {
    return AppUiUtils(
      borderRadius: borderRadius ?? this.borderRadius,
      cardElevation: cardElevation ?? this.cardElevation,
      bottomSheetBorderRadius:
          bottomSheetBorderRadius ?? this.bottomSheetBorderRadius,
      fontFamily: fontFamily ?? this.fontFamily,
      secondaryFontFamily: secondaryFontFamily ?? this.secondaryFontFamily,
    );
  }

  @override
  AppUiUtils lerp(ThemeExtension<AppUiUtils>? other, double t) {
    if (other is! AppUiUtils) {
      return this;
    }

    return AppUiUtils(
      borderRadius: other.borderRadius,
      cardElevation: other.cardElevation,
      bottomSheetBorderRadius: other.bottomSheetBorderRadius,
      fontFamily: other.fontFamily,
      secondaryFontFamily: other.secondaryFontFamily,
    );
  }
}
