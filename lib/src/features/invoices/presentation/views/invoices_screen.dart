import 'package:auto_parts/src/common/app_widgets/app_drop_down.dart';
import 'package:auto_parts/src/common/app_widgets/app_empty_widget.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/cart/presentation/views/widgets/cart_button.dart';
import 'package:auto_parts/src/features/choose_customer/domain/models/customer/customer_model.dart';
import 'package:auto_parts/src/features/choose_customer/presentation/providers/customers_provider.dart';
import 'package:auto_parts/src/features/invoices/presentation/providers/invoices_provider.dart';
import 'package:auto_parts/src/features/invoices/presentation/views/widgets/invoice_widget.dart';
import 'package:auto_parts/src/features/invoices/presentation/views/widgets/invoices_filters_sheet.dart';
import 'package:auto_parts/src/utils/extensions/app_date_time_extension.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class InvoicesScreen extends HookConsumerWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.read(invoicesFilterProvider);

    final startDateController =
        useTextEditingController(text: filter.startDate?.dateWithYear);
    final endDateController =
        useTextEditingController(text: filter.endDate?.dateWithYear);

    return AppScaffold(
      appBar: AppBar(
        title: AppText(
          text: context.appLocalizations.invoices,
        ),
        actions: const [
          CartButton(),
        ],
      ),
      body: Column(
        children: [
          ref.watch(customersProvider).when(
                data: (customers) {
                  final currentCustomerId =
                      ref.watch(authUserProvider).valueOrNull!.customerId!;

                  final customer = customers
                      .where(
                        (element) => element.id == currentCustomerId,
                      )
                      .firstOrNull;

                  return AppDropDown<Customer>(
                    selectedItem: customer,
                    hintText: context.appLocalizations.chooseCustomer,
                    dropdownTitle: context.appLocalizations.selectCustomer,
                    items: customers,
                    string: (item) => item.name,
                    onChanged: (value) async {
                      if (value == null) return;

                      final user = ref.read(authUserProvider);

                      await ref.read(authUserProvider.notifier).setAuthUser(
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  hintText: context.appLocalizations.from,
                  suffix: const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(
                      Icons.calendar_today_rounded,
                    ),
                  ),
                  onTap: () async {
                    final filter = ref.read(invoicesFilterProvider);

                    final selectedDate = await showDatePicker(
                      context: context,
                      initialDate: filter.startDate ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );

                    if (selectedDate == null) return;

                    startDateController.text = selectedDate.dateWithYear;

                    ref.read(invoicesFilterProvider.notifier).updateFilter(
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  readOnly: true,
                  hintText: context.appLocalizations.to,
                  suffix: const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(
                      Icons.calendar_today_rounded,
                    ),
                  ),
                  onTap: () async {
                    final filter = ref.read(invoicesFilterProvider);

                    final selectedDate = await showDatePicker(
                      context: context,
                      initialDate: filter.endDate ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );

                    if (selectedDate == null) return;

                    endDateController.text = selectedDate.dateWithYear;

                    ref.read(invoicesFilterProvider.notifier).updateFilter(
                          filter.copyWith(
                            endDate: selectedDate,
                          ),
                        );
                  },
                ),
              ),
              IconButton(
                onPressed: () {
                  showModalBottomSheet<void>(
                    context: context,
                    showDragHandle: true,
                    isScrollControlled: true,
                    builder: (context) {
                      return const InvoicesFiltersSheet();
                    },
                  );
                },
                icon: Icon(
                  (ref.watch(invoicesFilterProvider).statuses?.isEmpty ??
                              true) &&
                          (ref
                                  .watch(invoicesFilterProvider)
                                  .invoiceNumber
                                  ?.isEmpty ??
                              true)
                      ? Icons.filter_alt_outlined
                      : Icons.filter_alt_off,
                ),
              ),
              // const Spacer(),
              // AppButton(
              //   onPressed: () {},
              //   text: context.appLocalizations.search,
              //   padding: const EdgeInsets.symmetric(
              //     horizontal: 12,
              //     vertical: 8,
              //   ),
              // ),
            ],
          ),
          AppSpaces.v16,
          Expanded(
            child: ref.watch(invoicesProvider).when(
                  error: (error, stackTrace) => const AppEmptyWidget(),
                  loading: AppLoader.new,
                  data: (invoices) {
                    if (invoices.isEmpty) {
                      return AppEmptyWidget(
                        text: context.appLocalizations.noInvoicesForDateRange,
                      );
                    }

                    return ListView.separated(
                      itemCount: invoices.length,
                      itemBuilder: (context, index) {
                        final invoice = invoices[index];

                        return InvoiceWidget(
                          invoice: invoice,
                        );
                      },
                      separatorBuilder: (context, index) => AppSpaces.v16,
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }
}
