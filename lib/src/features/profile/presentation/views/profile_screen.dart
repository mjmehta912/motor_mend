import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_image.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
import 'package:auto_parts/src/utils/assets/app_assets.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const profilePhotoSize = 120.00;
    final topMargin = context.screenHeight * 0.15;

    final user = ref.read(authUserProvider).valueOrNull;

    final type = user?.userType ?? 0;

    final userType = type == 1
        ? context.appLocalizations.salesman
        : type == 2
            ? context.appLocalizations.customer
            : context.appLocalizations.admin;

    return AppScaffold(
      bgColor: context.appColors.darkBg,
      padding: EdgeInsets.zero,
      appBar: AppBar(
        title: AppText(
          text: context.appLocalizations.profile,
        ),
        backgroundColor: context.appColors.darkBg,
        titleTextStyle: Theme.of(context)
            .appBarTheme
            .titleTextStyle
            ?.copyWith(color: context.appColors.secondary),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: context.appColors.primaryBg,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(32),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            margin: EdgeInsets.only(top: topMargin),
            width: context.screenWidth,
            child: Column(
              children: [
                AppSpaces.v(profilePhotoSize / 2),
                AppSpaces.v16,
                AppText(
                  text: user?.fullName ?? '',
                  style: context.textTheme.titleLarge,
                ),
                AppSpaces.v16,
                AppText(
                  text: userType,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.appColors.redText,
                  ),
                ),
                AppSpaces.v32,
                ListTile(
                  onTap: () {
                    context.pushNamed(AppRoutes.resetPassword.name);
                  },
                  contentPadding: EdgeInsets.zero,
                  title: AppText(
                    text: context.appLocalizations.resetPassword,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontSize: 20,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    color: context.appColors.textColor,
                  ),
                ),
                Divider(
                  color: context.appColors.textColor,
                  thickness: 0.5,
                  height: 16,
                ),
                ListTile(
                  onTap: () {
                    context.pushNamed(
                      AppRoutes.chooseCustomer.name,
                      extra: true,
                    );
                  },
                  contentPadding: EdgeInsets.zero,
                  title: AppText(
                    text: context.appLocalizations.changeCompany,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontSize: 20,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    color: context.appColors.textColor,
                  ),
                ),
                Divider(
                  color: context.appColors.textColor,
                  thickness: 0.5,
                  height: 16,
                ),
                ListTile(
                  onTap: () {
                    context.pushNamed(AppRoutes.orders.name);
                  },
                  contentPadding: EdgeInsets.zero,
                  title: AppText(
                    text: context.appLocalizations.orders,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontSize: 20,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    color: context.appColors.textColor,
                  ),
                ),
                Divider(
                  color: context.appColors.textColor,
                  thickness: 0.5,
                  height: 16,
                ),
                ListTile(
                  onTap: () {
                    context.pushNamed(AppRoutes.productStockRate.name);
                  },
                  contentPadding: EdgeInsets.zero,
                  title: AppText(
                    text: context.appLocalizations.itemStockRate,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontSize: 20,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    color: context.appColors.textColor,
                  ),
                ),
                Divider(
                  color: context.appColors.textColor,
                  thickness: 0.5,
                  height: 16,
                ),
                FutureBuilder(
                  future: PackageInfo.fromPlatform(),
                  builder: (context, snapshot) {
                    final info = snapshot.data;

                    if (info == null) {
                      return Container();
                    }

                    final version = info.version;

                    return Align(
                      alignment: Alignment.centerRight,
                      child: AppText(
                        text: 'V$version',
                        style: context.textTheme.bodyMedium,
                      ),
                    );
                  },
                ),
                const Spacer(),
                Theme(
                  data: Theme.of(context).copyWith(
                    elevatedButtonTheme: ElevatedButtonThemeData(
                      style:
                          Theme.of(context).elevatedButtonTheme.style?.copyWith(
                                foregroundColor: WidgetStatePropertyAll(
                                  context.appColors.pureWhite,
                                ),
                              ),
                    ),
                  ),
                  child: AppButton(
                    onPressed: () {
                      ref.read(authUserProvider.notifier).removeAuthUser();
                    },
                    text: context.appLocalizations.logout,
                    color: context.appColors.redText,
                    width: context.screenWidth * 0.7,
                  ),
                ),
                AppSpaces.v16,
              ],
            ),
          ),
          Positioned(
            top: topMargin - profilePhotoSize / 2,
            left: context.screenWidth / 2 - profilePhotoSize / 2,
            child: AppImage.asset(
              path: AppAssets.userAvatar,
              height: profilePhotoSize,
              width: profilePhotoSize,
              radius: BorderRadius.circular(100),
            ),
          ),
        ],
      ),
    );
  }
}
