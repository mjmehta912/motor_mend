import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_drop_down.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/choose_customer/domain/models/customer/customer_model.dart';
import 'package:auto_parts/src/features/choose_customer/presentation/providers/customers_provider.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ChooseCustomerScreen extends HookConsumerWidget {
  const ChooseCustomerScreen({
    super.key,
    this.fromProfile = false,
  });

  final bool fromProfile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(false);

    return Theme(
      data: Theme.of(context).copyWith(
        appBarTheme: AppBarTheme(
          foregroundColor: context.appColors.secondary,
        ),
      ),
      child: AppScaffold(
        bgColor: context.appColors.darkBg,
        padding: EdgeInsets.zero,
        appBar: AppBar(
          title: AppText(
            text: context.appLocalizations.customer,
          ),
          backgroundColor: context.appColors.darkBg,
          titleTextStyle: Theme.of(context)
              .appBarTheme
              .titleTextStyle
              ?.copyWith(color: context.appColors.secondary),
        ),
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
                    text: context.appLocalizations.chooseCustomer,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: context.appColors.pureWhite,
                        ),
                  ),
                  AppSpaces.v16,
                  AppText(
                    text: context.appLocalizations.toPlaceOrder,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: context.appColors.pureWhite,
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
                child: ref.watch(customersProvider).when(
                      data: (customers) {
                        final customerId =
                            ref.read(authUserProvider).valueOrNull?.customerId;

                        final customer = customers
                            .where(
                              (element) => element.id == customerId,
                            )
                            .firstOrNull;

                        final selectedCustomer = useState<Customer?>(customer);

                        Future<void> onCustomerSelected() async {
                          final customer = selectedCustomer.value;

                          if (customer == null) {
                            context.showErrorSnackBar(
                              context.appLocalizations.chooseCustomer,
                            );
                            return;
                          }

                          isLoading.value = true;

                          final user = ref.read(authUserProvider);

                          await ref.read(authUserProvider.notifier).setAuthUser(
                                user.valueOrNull!.copyWith(
                                  customerId: customer.id,
                                ),
                              );

                          isLoading.value = false;

                          // if (fromProfile &&
                          //     context.mounted &&
                          //     context.canPop()) {
                          //   context.pop();
                          // }
                        }

                        return ListView(
                          children: [
                            AppSpaces.v64,
                            AppDropDown<Customer>(
                              selectedItem: selectedCustomer.value,
                              hintText: context.appLocalizations.chooseCustomer,
                              dropdownTitle:
                                  context.appLocalizations.selectCustomer,
                              items: customers,
                              string: (item) => item.name,
                              onChanged: (value) {
                                selectedCustomer.value = value;
                              },
                              prefix: const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Icon(
                                  Icons.house_siding_rounded,
                                ),
                              ),
                            ),
                            AppSpaces.v32,
                            Align(
                              child: AppButton(
                                onPressed: onCustomerSelected,
                                isLoading: isLoading.value,
                                text: context.appLocalizations.continueText,
                              ),
                            ),
                            AppSpaces.v16,
                          ],
                        );
                      },
                      error: (error, stackTrace) => const SizedBox(),
                      loading: AppLoader.new,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
