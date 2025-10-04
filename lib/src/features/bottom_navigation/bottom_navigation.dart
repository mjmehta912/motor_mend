import 'package:auto_parts/src/common/app_widgets/app_svg.dart';
import 'package:auto_parts/src/utils/assets/app_assets.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BottomNavigationPage extends StatefulWidget {
  const BottomNavigationPage({
    required this.child,
    super.key,
  });

  final StatefulNavigationShell child;

  @override
  State<BottomNavigationPage> createState() => _BottomNavigationPageState();
}

class _BottomNavigationPageState extends State<BottomNavigationPage> {
  @override
  Widget build(BuildContext context) {
    final items = [
      AppBottomNavItem(
        path: AppAssets.search,
        label: context.appLocalizations.search,
      ),
      AppBottomNavItem(
        path: AppAssets.invoices,
        label: context.appLocalizations.invoices,
      ),
      AppBottomNavItem(
        path: AppAssets.ledger,
        label: context.appLocalizations.ledger,
      ),
      AppBottomNavItem(
        path: AppAssets.outstanding,
        label: context.appLocalizations.due,
      ),
      AppBottomNavItem(
        path: AppAssets.profile,
        label: context.appLocalizations.profile,
      ),
    ];

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        // showSelectedLabels: false,
        // showUnselectedLabels: false,
        currentIndex: widget.child.currentIndex,
        onTap: (index) {
          widget.child.goBranch(
            index,
            initialLocation: index == widget.child.currentIndex,
          );
          setState(() {});
        },
        items: items
            .map(
              (item) => BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: AppSvg(
                    path: item.path,
                    color: context.appColors.darkGreyText,
                  ),
                ),
                activeIcon: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: AppSvg(
                    path: item.path,
                    color: context.appColors.primary,
                  ),
                ),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class AppBottomNavItem {
  const AppBottomNavItem({
    required this.path,
    required this.label,
  });

  final String path;
  final String label;
}
