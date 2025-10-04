import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(
        child: AppText(
          text: context.appLocalizations.splashTitle,
          style: context.textTheme.titleLarge
              ?.copyWith(color: context.appColors.primary),
        ),
      ),
    );
  }
}
