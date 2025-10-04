// ignore_for_file: lines_longer_than_80_chars

import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_drop_down.dart';
import 'package:auto_parts/src/common/app_widgets/app_empty_widget.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/common/app_widgets/pdf_preview_screen.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/cart/presentation/views/widgets/cart_button.dart';
import 'package:auto_parts/src/features/choose_customer/domain/models/customer/customer_model.dart';
import 'package:auto_parts/src/features/choose_customer/presentation/providers/customers_provider.dart';
import 'package:auto_parts/src/features/ledger/presentation/providers/ledger_provider.dart';
import 'package:auto_parts/src/features/ledger/presentation/views/widget/ledger_widget.dart';
import 'package:auto_parts/src/features/router/app_router.dart';
import 'package:auto_parts/src/utils/extensions/app_date_time_extension.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LedgerScreen extends HookConsumerWidget {
  const LedgerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.read(ledgerFilterProvider);

    final startDateController =
        useTextEditingController(text: filter.startDate?.dateWithYear);
    final endDateController =
        useTextEditingController(text: filter.endDate?.dateWithYear);

    final downloading = useState(false);

    return AppScaffold(
      padding: EdgeInsets.zero,
      appBar: AppBar(
        title: AppText(
          text: context.appLocalizations.ledger,
        ),
        actions: const [
          CartButton(),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                ref.watch(customersProvider).when(
                      data: (customers) {
                        final currentCustomerId = ref
                            .watch(authUserProvider)
                            .valueOrNull!
                            .customerId!;

                        final customer = customers
                            .where(
                              (element) => element.id == currentCustomerId,
                            )
                            .firstOrNull;

                        return AppDropDown<Customer>(
                          selectedItem: customer,
                          hintText: context.appLocalizations.chooseCustomer,
                          dropdownTitle:
                              context.appLocalizations.selectCustomer,
                          items: customers,
                          string: (item) => item.name,
                          onChanged: (value) async {
                            if (value == null) return;

                            final user = ref.read(authUserProvider);

                            await ref
                                .read(authUserProvider.notifier)
                                .setAuthUser(
                                  user.valueOrNull!.copyWith(
                                    customerId: value.id,
                                  ),
                                );
                          },
                          prefix: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Icon(
                              Icons.house_siding_rounded,
                            ),
                          ),
                        );
                      },
                      error: (error, stackTrace) => const SizedBox(),
                      loading: SizedBox.new,
                    ),
                AppSpaces.v8,
                Row(
                  children: [
                    SizedBox(
                      width: 140,
                      child: AppTextField(
                        controller: startDateController,
                        readOnly: true,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        hintText: context.appLocalizations.from,
                        suffix: const Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: Icon(
                            Icons.calendar_today_rounded,
                          ),
                        ),
                        onTap: () async {
                          final filter = ref.read(ledgerFilterProvider);

                          final selectedDate = await showDatePicker(
                            context: context,
                            initialDate: filter.startDate ?? DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                          );

                          if (selectedDate == null) return;

                          startDateController.text = selectedDate.dateWithYear;

                          ref.read(ledgerFilterProvider.notifier).updateFilter(
                                filter.copyWith(
                                  startDate: selectedDate,
                                ),
                              );
                        },
                      ),
                    ),
                    AppSpaces.h8,
                    SizedBox(
                      width: 140,
                      child: AppTextField(
                        controller: endDateController,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        readOnly: true,
                        hintText: context.appLocalizations.to,
                        suffix: const Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: Icon(
                            Icons.calendar_today_rounded,
                          ),
                        ),
                        onTap: () async {
                          final filter = ref.read(ledgerFilterProvider);

                          final selectedDate = await showDatePicker(
                            context: context,
                            initialDate: filter.endDate ?? DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                          );

                          if (selectedDate == null) return;

                          endDateController.text = selectedDate.dateWithYear;

                          ref.read(ledgerFilterProvider.notifier).updateFilter(
                                filter.copyWith(
                                  endDate: selectedDate,
                                ),
                              );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          AppSpaces.v16,
          Expanded(
            child: ref.watch(ledgerProvider).when(
                  error: (error, stackTrace) => const AppEmptyWidget(),
                  loading: AppLoader.new,
                  data: (ledgers) {
                    if (ledgers.isEmpty) {
                      return AppEmptyWidget(
                        text: context.appLocalizations.noLedgerForDateRange,
                      );
                    }

                    return Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: context.appColors.darkBg,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              AppSpaces.h16,
                              Expanded(
                                flex: 3,
                                child: AppText(
                                  text: context.appLocalizations.description,
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    color: context.appColors.secondary,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: AppText(
                                  text: context.appLocalizations.debit,
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    color: context.appColors.secondary,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: AppText(
                                  text: context.appLocalizations.credit,
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    color: context.appColors.secondary,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: AppText(
                                  text: context.appLocalizations.balance,
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    color: context.appColors.secondary,
                                  ),
                                ),
                              ),
                              AppSpaces.h16,
                            ],
                          ),
                        ),
                        Expanded(
                          child: ListView.separated(
                            itemCount: ledgers.length,
                            itemBuilder: (context, index) {
                              final ledger = ledgers[index];

                              return LedgerWidget(
                                ledger: ledger,
                              );
                            },
                            separatorBuilder: (context, index) => Divider(
                              height: 16,
                              color: context.appColors.darkBg,
                            ),
                          ),
                        ),
                        AppSpaces.v16,
                        AppButton(
                          width: context.screenWidth * 0.8,
                          onPressed: () async {
                            if (downloading.value) return;

                            downloading.value = true;

                            final pdfBytes = await ref
                                .read(ledgerProvider.notifier)
                                .downloadLedger();

                            downloading.value = false;

                            if (!context.mounted) return;

                            final name =
                                'ledger-${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}_${DateTime.now().hour}-${DateTime.now().minute}-${DateTime.now().second}';

                            await context.pushNamed(
                              AppRoutes.pdfPreview.name,
                              extra: PdfPreviewParams(
                                fileName: name,
                                pdfBytes: pdfBytes,
                              ),
                            );

                            // context.showSuccessSnackBar(
                            //   context.appLocalizations.ledgerPdfDownload,
                            // );
                          },
                          text: context.appLocalizations.download,
                          isLoading: downloading.value,
                        ),
                      ],
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }
}
