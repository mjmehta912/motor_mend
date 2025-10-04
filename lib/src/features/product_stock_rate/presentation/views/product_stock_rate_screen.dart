import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/cart/presentation/views/widgets/cart_button.dart';
import 'package:auto_parts/src/features/product_stock_rate/presentation/providers/product_stock_rate_provider.dart';
import 'package:auto_parts/src/features/product_stock_rate/presentation/views/widgets/product_stock_rate_list_view.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProductStockRateScreen extends HookConsumerWidget {
  const ProductStockRateScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchText = useState('');
    final searchTextController = useTextEditingController();

    return AppScaffold(
      appBar: AppBar(
        title: AppText(
          text: context.appLocalizations.itemStockRate,
        ),
        actions: const [
          CartButton(),
        ],
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      body: Column(
        children: [
          AppSpaces.v16,
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: searchTextController,
                  onChanged: (value) {
                    searchText.value = value;

                    final filter = ref.read(productStockRateFilterProvider);

                    ref
                        .read(productStockRateFilterProvider.notifier)
                        .updateFilter(
                          filter: filter.copyWith(
                            searchText: searchText.value,
                          ),
                        );
                  },
                  prefix: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.search,
                    ),
                  ),
                  suffix: searchText.value.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            searchText.value = '';
                            searchTextController.clear();

                            final filter =
                                ref.read(productStockRateFilterProvider);

                            ref
                                .read(
                                  productStockRateFilterProvider.notifier,
                                )
                                .updateFilter(
                                  filter: filter.copyWith(
                                    searchText: searchText.value,
                                  ),
                                );
                          },
                          icon: const Icon(
                            Icons.clear,
                          ),
                        )
                      : null,
                  hintText: context.appLocalizations.searchHint,
                ),
              ),
            ],
          ),
          AppSpaces.v16,
          const Expanded(child: ProductStockRateListView()),
        ],
      ),
    );
  }
}
