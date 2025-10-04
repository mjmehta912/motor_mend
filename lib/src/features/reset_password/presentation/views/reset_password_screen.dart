import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ResetPasswordScreen extends HookConsumerWidget {
  const ResetPasswordScreen({
    super.key,
    this.generatePassword = false,
  });

  final bool generatePassword;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usernameController = useTextEditingController();
    final passwordController = useTextEditingController();
    final newPasswordController = useTextEditingController();
    final confirmNewPasswordController = useTextEditingController();
    final hideOldPassword = useState(true);
    final hideNewPassword = useState(true);
    final hideConfirmNewPassword = useState(true);

    final formKey = useMemoized(GlobalKey<FormState>.new);

    final isLoading = useState(false);

    Future<void> resetPressed() async {
      if (!formKey.currentState!.validate()) return;

      isLoading.value = true;

      final eitherType = await ref.read(authRepositoryProvider).resetPassword(
            username: usernameController.text.trim(),
            password: newPasswordController.text.trim(),
          );

      eitherType.fold(
        (exception) {
          context.showErrorSnackBar(exception.message);
        },
        (success) {
          context.showSuccessSnackBar(
            generatePassword
                ? context.appLocalizations.generatePasswordSuccess
                : context.appLocalizations.resetPasswordSuccess,
          );
        },
      );

      if (!context.mounted) return;

      context.pop();

      isLoading.value = false;
    }

    return Theme(
      data: Theme.of(context).copyWith(
        appBarTheme: AppBarTheme(
          foregroundColor: context.appColors.secondary,
        ),
      ),
      child: AppScaffold(
        bgColor: context.appColors.darkBg,
        appBar: AppBar(
          title: AppText(
            text: generatePassword
                ? context.appLocalizations.generatePassword
                : context.appLocalizations.resetPassword,
          ),
          backgroundColor: context.appColors.darkBg,
          titleTextStyle: Theme.of(context)
              .appBarTheme
              .titleTextStyle
              ?.copyWith(color: context.appColors.secondary),
        ),
        body: Form(
          key: formKey,
          child: Column(
            children: [
              AppSpaces.v64,
              AppTextField(
                controller: usernameController,
                labelText: context.appLocalizations.userName,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return context.appLocalizations.userNameRequired;
                  }
                  return null;
                },
              ),
              if (!generatePassword) ...[
                AppSpaces.v16,
                AppTextField(
                  controller: passwordController,
                  labelText: context.appLocalizations.oldPassword,
                  textInputType: TextInputType.visiblePassword,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.appLocalizations.passwordRequired;
                    }
                    return null;
                  },
                  obscureText: hideOldPassword.value,
                  suffix: IconButton(
                    icon: Icon(
                      hideOldPassword.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                      color: context.appColors.textColor,
                    ),
                    onPressed: () {
                      hideOldPassword.value = !hideOldPassword.value;
                    },
                  ),
                ),
              ],
              AppSpaces.v16,
              AppTextField(
                controller: newPasswordController,
                labelText: context.appLocalizations.newPassword,
                textInputType: TextInputType.visiblePassword,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return context.appLocalizations.passwordRequired;
                  }
                  return null;
                },
                obscureText: hideNewPassword.value,
                suffix: IconButton(
                  icon: Icon(
                    hideNewPassword.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: context.appColors.textColor,
                  ),
                  onPressed: () {
                    hideNewPassword.value = !hideNewPassword.value;
                  },
                ),
              ),
              AppSpaces.v16,
              AppTextField(
                controller: confirmNewPasswordController,
                labelText: context.appLocalizations.confirmPassword,
                textInputType: TextInputType.visiblePassword,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return context.appLocalizations.passwordRequired;
                  }
                  if (value != newPasswordController.text) {
                    return context.appLocalizations.passwordNotMatch;
                  }
                  return null;
                },
                obscureText: hideConfirmNewPassword.value,
                suffix: IconButton(
                  icon: Icon(
                    hideConfirmNewPassword.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: context.appColors.textColor,
                  ),
                  onPressed: () {
                    hideConfirmNewPassword.value =
                        !hideConfirmNewPassword.value;
                  },
                ),
              ),
              AppSpaces.v64,
              AppButton(
                width: context.screenWidth,
                onPressed: resetPressed,
                text: context.appLocalizations.continueText,
                isLoading: isLoading.value,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
