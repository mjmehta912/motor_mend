import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/sign_in_state_provider.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
import 'package:auto_parts/src/l10n/app_localizations.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SignInScreen extends HookConsumerWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usernameController = useTextEditingController();
    final passwordController = useTextEditingController();
    final formKey = useMemoized(GlobalKey<FormState>.new);
    final hidePassword = useState(true);

    final provider = ref.watch(signInStateProvider);
    final isLoading = provider.isLoading;

    ref.listen(
      signInStateProvider,
      (previous, next) {
        final error = next.asError?.error;

        if (error != null && context.mounted) {
          context.showErrorSnackBar(error.toString());
          return;
        }
      },
    );

    Future<void> signInPressed() async {
      if (isLoading) return;

      final valid = formKey.currentState?.validate() ?? false;

      if (!valid) return;

      final username = usernameController.text.trim();
      final password = passwordController.text.trim();

      await ref.read(signInStateProvider.notifier).signIn(
            username: username,
            password: password,
          );
    }

    return AppScaffold(
      bgColor: context.appColors.darkBg,
      padding: EdgeInsets.zero,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppSpaces.v64,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: AppLocalizations.of(context)!.signInTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: context.appColors.pureWhite,
                        fontFamily: context.appUiUtils.secondaryFontFamily,
                      ),
                ),
                AppSpaces.v16,
                AppText(
                  text: AppLocalizations.of(context)!.signInSubTitle,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: context.appColors.pureWhite,
                        fontFamily: context.appUiUtils.secondaryFontFamily,
                      ),
                ),
                AppSpaces.v64,
              ],
            ),
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: context.appColors.primaryBg,
                borderRadius: BorderRadius.circular(32),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    AppSpaces.v16,
                    Center(
                      child: AppText(
                        text: context.appLocalizations.splashTitle,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: context.appColors.darkBg,
                              fontWeight: FontWeight.bold,
                              fontFamily:
                                  context.appUiUtils.secondaryFontFamily,
                            ),
                      ),
                    ),
                    AppSpaces.v64,
                    AppTextField(
                      controller: usernameController,
                      labelText: AppLocalizations.of(context)!.userName,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppLocalizations.of(context)!.userNameRequired;
                        }
                        return null;
                      },
                    ),
                    AppSpaces.v16,
                    AppTextField(
                      controller: passwordController,
                      labelText: AppLocalizations.of(context)!.password,
                      textInputType: TextInputType.visiblePassword,
                      obscureText: hidePassword.value,
                      suffix: IconButton(
                        onPressed: () =>
                            hidePassword.value = !hidePassword.value,
                        icon: Icon(
                          hidePassword.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppLocalizations.of(context)!.passwordRequired;
                        }
                        return null;
                      },
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: AppTextButton(
                        text: context.appLocalizations.generatePassword,
                        onPressed: () {
                          context.pushNamed(
                            AppRoutes.resetPassword.name,
                            extra: true,
                          );
                        },
                      ),
                    ),
                    AppSpaces.v32,
                    Align(
                      child: AppButton(
                        onPressed: signInPressed,
                        text: AppLocalizations.of(context)!.login,
                        isLoading: isLoading,
                      ),
                    ),
                    AppSpaces.v16,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
