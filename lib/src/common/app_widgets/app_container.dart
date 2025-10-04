import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

class AppContainer extends StatelessWidget {
  const AppContainer({
    super.key,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    this.child,
    this.onTap,
  });

  final EdgeInsetsGeometry padding;
  final Widget? child;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: context.appUiUtils.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(context.appUiUtils.borderRadius),
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: context.appColors.containerBg,
            borderRadius:
                BorderRadius.circular(context.appUiUtils.borderRadius),
            border: Border.all(
              color: context.appColors.lightGreyText!,
            ),
          ),
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}
