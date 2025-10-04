import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

class AppEmptyWidget extends StatelessWidget {
  const AppEmptyWidget({super.key, this.text});
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppText(
        text: text ?? context.appLocalizations.nothingToShow,
        style: context.textTheme.titleMedium,
      ),
    );
  }
}
