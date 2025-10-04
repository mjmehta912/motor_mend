import 'package:auto_parts/src/features/localization/app_language.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
import 'package:auto_parts/src/features/theme/app_theme.dart';
import 'package:auto_parts/src/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AutoParts extends ConsumerWidget {
  const AutoParts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(appThemeProvider);
    final lang = ref.watch(appLanguageProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Motor Mend',
      theme: theme,
      locale: Locale(lang.code),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}
