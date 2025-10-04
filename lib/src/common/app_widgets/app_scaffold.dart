import 'package:auto_parts/src/features/localization/app_language.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppScaffold extends ConsumerWidget {
  const AppScaffold({
    required this.body,
    super.key,
    this.bgColor,
    this.appBar,
    this.bottomNavigationBar,
    this.drawer,
    this.floatingActionButton,
    this.showHeader = false,
    this.padding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 16,
    ),
    this.floatingActionButtonLocation =
        FloatingActionButtonLocation.centerFloat,
    this.loadingOverlay = false,
  });

  final Widget body;
  final Color? bgColor;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? floatingActionButton;
  final bool showHeader;
  final EdgeInsetsGeometry padding;
  final FloatingActionButtonLocation floatingActionButtonLocation;
  final bool loadingOverlay;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      onDoubleTap: kDebugMode
          ? () {
              // change language
              final current = ref.read(appLanguageProvider);
              final next = current == Language.english
                  ? Language.hebrew
                  : Language.english;

              ref.read(appLanguageProvider.notifier).changeLang(
                    next,
                  );
            }
          : null,
      child: Scaffold(
        appBar: appBar,
        bottomNavigationBar: bottomNavigationBar,
        backgroundColor: bgColor,
        drawer: drawer,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: floatingActionButtonLocation,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: padding,
                    child: body,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
