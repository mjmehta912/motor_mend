import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_check_box.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/invoices/presentation/providers/invoices_provider.dart';
import 'package:auto_parts/src/features/invoices/utils/invoice_status.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

enum InvoiceFilters {
  status,
  invoiceNumber;

  String getString(BuildContext context) {
    switch (this) {
      case status:
        return context.appLocalizations.status;
      case invoiceNumber:
        return context.appLocalizations.invoiceNumber;
    }
  }
}

class InvoicesFiltersSheet extends HookConsumerWidget {
  const InvoicesFiltersSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilterIndex = useState(0);

    var filter = ref.read(invoicesFilterProvider);

    final selectedStatuses = useState(filter.statuses ?? []);

    final invoiceNumberController =
        useTextEditingController(text: filter.invoiceNumber);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      height: context.screenHeight * 0.5,
      margin: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      width: context.screenWidth,
      child: Column(
        children: [
          const Divider(),
          Row(
            children: [
              AppText(
                text: context.appLocalizations.filterInvoice,
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.appColors.textColor,
                ),
              ),
              const Spacer(),
              AppButton(
                onPressed: () {
                  filter = filter.copyWith(
                    statuses: selectedStatuses.value,
                    invoiceNumber: invoiceNumberController.text,
                  );

                  ref
                      .read(invoicesFilterProvider.notifier)
                      .updateFilter(filter);
                  Navigator.pop(context);
                },
                text: context.appLocalizations.apply,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int index = 0;
                        index < InvoiceFilters.values.length;
                        index++)
                      InkWell(
                        onTap: () {
                          selectedFilterIndex.value = index;
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          child: AppText(
                            text:
                                InvoiceFilters.values[index].getString(context),
                            style: context.textTheme.titleMedium?.copyWith(
                              color: selectedFilterIndex.value == index
                                  ? context.appColors.redText
                                  : context.appColors.textColor,
                            ),
                          ),
                        ),
                      ),
                    AppSpaces.v4,
                  ],
                ),
                const VerticalDivider(),
                Expanded(
                  child: Column(
                    children: [
                      if (selectedFilterIndex.value ==
                          InvoiceFilters.status.index)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                AppTextButton(
                                  text: context.appLocalizations.selectAll,
                                  onPressed: () {
                                    selectedStatuses.value =
                                        InvoiceStatus.values;
                                  },
                                ),
                                const Spacer(),
                                AppTextButton(
                                  text: context.appLocalizations.clearAll,
                                  onPressed: () {
                                    selectedStatuses.value = [];
                                  },
                                ),
                              ],
                            ),
                            for (final status in InvoiceStatus.values)
                              InkWell(
                                onTap: () {
                                  final tempList =
                                      selectedStatuses.value.toList();
                                  if (selectedStatuses.value.contains(status)) {
                                    tempList.remove(status);
                                  } else {
                                    tempList.add(status);
                                  }
                                  selectedStatuses.value = tempList;
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  child: Row(
                                    children: [
                                      AppCheckBox(
                                        value: selectedStatuses.value
                                            .contains(status),
                                        onChanged: (value) {
                                          final tempList =
                                              selectedStatuses.value.toList();
                                          if (selectedStatuses.value
                                              .contains(status)) {
                                            tempList.remove(status);
                                          } else {
                                            tempList.add(status);
                                          }
                                          selectedStatuses.value = tempList;
                                        },
                                      ),
                                      AppSpaces.h8,
                                      Expanded(
                                        child: AppText(
                                          text: status.getString(context),
                                          style: context.textTheme.bodyMedium
                                              ?.copyWith(
                                            color: context.appColors.textColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      if (selectedFilterIndex.value ==
                          InvoiceFilters.invoiceNumber.index)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTextField(
                              controller: invoiceNumberController,
                              labelText: context.appLocalizations.invoiceNumber,
                              hintText: context.appLocalizations.invoiceNumber,
                              suffix: InkWell(
                                onTap: invoiceNumberController.clear,
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Icon(
                                    Icons.clear,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
