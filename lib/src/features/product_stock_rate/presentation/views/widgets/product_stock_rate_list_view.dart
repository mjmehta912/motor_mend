import 'package:auto_parts/src/common/app_widgets/app_empty_widget.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/features/product_stock_rate/presentation/providers/product_stock_rate_provider.dart';
import 'package:auto_parts/src/features/product_stock_rate/presentation/views/widgets/product_stock_rate_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProductStockRateListView extends HookConsumerWidget {
  const ProductStockRateListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final res = ref.watch(productStockRateProvider);

    // Set up scroll listener to trigger loadMore
    useEffect(
      () {
        void scrollListener() {
          if (scrollController.position.pixels >=
                  scrollController.position.maxScrollExtent &&
              !ref.read(productStockRateProvider).isLoading) {
            ref.read(productStockRateProvider.notifier).loadMore();
          }
        }

        scrollController.addListener(scrollListener);

        // Clean up the listener when the widget is disposed
        return () => scrollController.removeListener(scrollListener);
      },
      [scrollController],
    );

    return res.when(
      // skipLoadingOnReload: true,
      // skipLoadingOnRefresh: true,
      data: (products) {
        if (products.isEmpty) {
          return const AppEmptyWidget();
        }

        final isLoading = ref.read(productStockRateProvider).isLoading;
        final hasMore =
            ref.read(productStockRateProvider.notifier).getHasMore();

        return ListView.separated(
          controller: scrollController,
          itemCount: products.length + (hasMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == products.length) {
              if (!hasMore || !isLoading) {
                return const SizedBox();
              }

              return const Center(
                child: AppLoader(),
              );
            }

            final product = products[index];

            return ProductStockRateWidget(
              key: UniqueKey(),
              product: product,
            );
          },
          separatorBuilder: (context, index) {
            return AppSpaces.v16;
          },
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
