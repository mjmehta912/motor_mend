import 'package:auto_parts/src/features/theme/utils/app_colors.dart';
import 'package:auto_parts/src/features/theme/utils/app_ui_utils.dart';
import 'package:auto_parts/src/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension BuildContextX on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;

  AppColors get appColors => Theme.of(this).extension<AppColors>()!;

  AppUiUtils get appUiUtils => Theme.of(this).extension<AppUiUtils>()!;

  double get screenHeight => MediaQuery.of(this).size.height;

  double get screenWidth => MediaQuery.of(this).size.width;

  AppLocalizations get appLocalizations => AppLocalizations.of(this)!;

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showErrorSnackBar(
    String? text,
  ) =>
      ScaffoldMessenger.of(this).showSnackBar(
        SnackBar(
          backgroundColor: appColors.error,
          behavior: SnackBarBehavior.floating,
          content: Text(text ?? appLocalizations.somethingWentWrong),
        ),
      );

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSuccessSnackBar(
    String text,
  ) =>
      ScaffoldMessenger.of(this).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          content: Text(text),
        ),
      );
}
