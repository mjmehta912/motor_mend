import 'package:auto_parts/src/common/app_widgets/app_button.dart';
import 'package:auto_parts/src/common/app_widgets/app_drop_down.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/orders/domain/salesmen/salesman_model.dart';
import 'package:auto_parts/src/features/orders/presentation/providers/order_provider.dart';
import 'package:auto_parts/src/features/orders/presentation/providers/salesman_provider.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

class OrderFilterWidget extends HookConsumerWidget {
  const OrderFilterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(orderFilterProvider);
    final selectedStatus = useState<int?>(filter.status);
    final salesmenAsync = ref.watch(salesmanProvider);

    Future<void> selectFromDate() async {
      final picked = await showDatePicker(
        context: context,
        initialDate: filter.fromDate,
        firstDate: DateTime(2020),
        lastDate: filter.toDate,
      );

      if (picked != null) {
        ref.read(orderFilterProvider.notifier).updateFilter(
              filter: filter.copyWith(fromDate: picked),
            );
      }
    }

    Future<void> selectToDate() async {
      final picked = await showDatePicker(
        context: context,
        initialDate: filter.toDate,
        firstDate: filter.fromDate,
        lastDate: DateTime.now().add(const Duration(days: 365)),
      );

      if (picked != null) {
        ref.read(orderFilterProvider.notifier).updateFilter(
              filter: filter.copyWith(toDate: picked),
            );
      }
    }

    return Column(
      children: [
        // Salesman Dropdown
        salesmenAsync.when(
          data: (salesmen) {
            if (salesmen.isEmpty) {
              return const SizedBox();
            }

            // Create "All Salesmen" option using fromJson to avoid const issues
            final allSalesmenOption = Salesman.fromJson({
              'SECODE': '',
              'SENAME': 'All Salesmen',
            });

            // Add "All" option to the list
            final salesmenWithAll = [allSalesmenOption, ...salesmen];

            // Find selected salesman based on seCode
            final selectedSalesman = salesmenWithAll.firstWhere(
              (s) => s.id == filter.seCode,
              orElse: () => allSalesmenOption,
            );

            return AppDropDown<Salesman>(
              selectedItem: selectedSalesman,
              hintText: 'Select Salesman',
              dropdownTitle: 'Choose Salesman',
              items: salesmenWithAll,
              string: (item) => item.name,
              onChanged: (value) {
                ref.read(orderFilterProvider.notifier).updateFilter(
                      filter: filter.copyWith(
                        seCode: value?.id ?? '',
                      ),
                    );
              },
              prefix: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.person),
              ),
            );
          },
          loading: () => Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.person),
                SizedBox(width: 8),
                Text('Loading salesmen...'),
                Spacer(),
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ],
            ),
          ),
          error: (error, _) => Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.red),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.error, color: Colors.red),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Error loading salesmen',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ),
        ),
        AppSpaces.v12,
        // Date Pickers Row
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: selectFromDate,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: context.appColors.darkBg!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: 'From Date',
                        style: context.textTheme.bodySmall,
                      ),
                      AppSpaces.v4,
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 16),
                          AppSpaces.h8,
                          Expanded(
                            child: AppText(
                              text: DateFormat('dd MMM yyyy')
                                  .format(filter.fromDate),
                              style: context.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            AppSpaces.h12,
            Expanded(
              child: InkWell(
                onTap: selectToDate,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: context.appColors.darkBg!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: 'To Date',
                        style: context.textTheme.bodySmall,
                      ),
                      AppSpaces.v4,
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 16),
                          AppSpaces.h8,
                          Expanded(
                            child: AppText(
                              text: DateFormat('dd MMM yyyy')
                                  .format(filter.toDate),
                              style: context.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        AppSpaces.v12,
        // Status Filter Buttons
        Row(
          children: [
            Expanded(
              child: AppButton(
                onPressed: () {
                  selectedStatus.value = null;
                  ref.read(orderFilterProvider.notifier).updateFilter(
                        filter: filter.copyWith(status: null),
                      );
                },
                text: 'All',
                textStyle: context.textTheme.bodySmall,
              ),
            ),
            AppSpaces.h6,
            Expanded(
              child: AppButton(
                onPressed: () {
                  selectedStatus.value = 1;
                  ref.read(orderFilterProvider.notifier).updateFilter(
                        filter: filter.copyWith(status: 1),
                      );
                },
                text: 'Pending',
                textStyle: context.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                ),
              ),
            ),
            AppSpaces.h6,
            Expanded(
              child: AppButton(
                onPressed: () {
                  selectedStatus.value = 0;
                  ref.read(orderFilterProvider.notifier).updateFilter(
                        filter: filter.copyWith(status: 0),
                      );
                },
                text: 'Done',
                textStyle: context.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
