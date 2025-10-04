// ignore_for_file: deprecated_member_use

import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    required this.onPressed,
    required this.text,
    super.key,
    this.color,
    this.isLoading,
    this.padding,
    this.loaderColor,
    this.height,
    this.width,
    this.textStyle,
    this.constraints,
    this.prefix,
    this.suffix,
    this.elevation,
    this.onLongPress,
    this.enabled = true,
  });
  final void Function() onPressed;
  final void Function()? onLongPress;
  final String text;
  final Color? color;
  final TextStyle? textStyle;
  final bool? isLoading;
  final Color? loaderColor;
  final double? height;
  final double? width;
  final BoxConstraints? constraints;
  final EdgeInsets? padding;
  final Widget? prefix;
  final Widget? suffix;
  final double? elevation;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onLongPress: onLongPress,
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: elevation,
          shadowColor: color,
          minimumSize: Size.zero,
          padding: padding,
          backgroundColor:
              !enabled ? context.appColors.primary.withOpacity(0.25) : color,
          textStyle: textStyle,
        ),
        child: isLoading ?? false
            ? AppLoader(
                center: false,
                color: loaderColor ?? Theme.of(context).colorScheme.onPrimary,
                height: 30,
                width: 30,
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (prefix != null) ...[
                    prefix!,
                    AppSpaces.h8,
                  ],
                  AppText(
                    text: text,
                    style: textStyle,
                  ),
                  if (suffix != null) suffix!,
                ],
              ),
      ),
    );
  }
}
