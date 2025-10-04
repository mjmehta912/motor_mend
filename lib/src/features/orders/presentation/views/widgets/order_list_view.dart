import 'package:auto_parts/src/common/app_widgets/app_empty_widget.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/features/orders/presentation/providers/order_provider.dart';
import 'package:auto_parts/src/features/orders/presentation/views/widgets/order_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';

class OrderListView extends HookConsumerWidget {
  const OrderListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final res = ref.watch(orderProvider);
    final isLoadingMore = useState(false);

    return res.when(
      data: (orders) {
        if (orders.isEmpty) {
          return const AppEmptyWidget();
        }

        final hasMore = ref.read(orderProvider.notifier).getHasMore();

        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];
                  return OrderWidget(
                    key: ValueKey(order.invNo),
                    order: order,
                  );
                },
                separatorBuilder: (context, index) {
                  return AppSpaces.v16;
                },
              ),
            ),
            if (hasMore)
              Padding(
                padding: const EdgeInsets.all(10),
                child: isLoadingMore.value
                    ? const Center(
                        child: AppLoader(),
                      )
                    : TextButton(
                        onPressed: () async {
                          isLoadingMore.value = true;
                          await ref.read(orderProvider.notifier).loadMore();
                          isLoadingMore.value = false;
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 45),
                        ),
                        child: const Text('Load More Orders'),
                      ),
              ),
          ],
        );
      },
      error: (error, stackTrace) {
        return const AppEmptyWidget();
      },
      loading: () {
        return const AppLoader();
      },
    );
  }
}
