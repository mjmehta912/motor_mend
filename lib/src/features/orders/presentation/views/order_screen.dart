import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/features/cart/presentation/views/widgets/cart_button.dart';
import 'package:auto_parts/src/features/orders/presentation/providers/order_provider.dart';
import 'package:auto_parts/src/features/orders/presentation/views/widgets/order_filter_widget.dart';
import 'package:auto_parts/src/features/orders/presentation/views/widgets/order_list_view.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class OrderScreen extends HookConsumerWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderState = ref.watch(orderProvider);
    final totalCount = orderState.maybeWhen(
      data: (_) {
        final count = ref.read(orderProvider.notifier).getTotalCount();
        return count > 0 ? count : null;
      },
      orElse: () => null,
    );

    return AppScaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: context.appLocalizations.orders, // Add to localizations
            ),
            if (totalCount != null && totalCount > 0)
              AppText(
                text: 'Total: $totalCount',
                style: context.textTheme.bodySmall,
              ),
          ],
        ),
        actions: const [
          CartButton(),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      body: const Column(
        children: [
          AppSpaces.v16,
          OrderFilterWidget(),
          AppSpaces.v16,
          Expanded(child: OrderListView()),
        ],
      ),
    );
  }
}
