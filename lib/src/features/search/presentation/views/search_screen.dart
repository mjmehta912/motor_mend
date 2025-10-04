import 'package:auto_parts/src/common/app_widgets/app_empty_widget.dart';
import 'package:auto_parts/src/common/app_widgets/app_loader.dart';
import 'package:auto_parts/src/common/app_widgets/app_scaffold.dart';
import 'package:auto_parts/src/common/app_widgets/app_spaces.dart';
import 'package:auto_parts/src/common/app_widgets/app_text.dart';
import 'package:auto_parts/src/common/app_widgets/app_text_field.dart';
import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/cart/presentation/views/widgets/cart_button.dart';
import 'package:auto_parts/src/features/choose_customer/presentation/providers/customers_provider.dart';
import 'package:auto_parts/src/features/notifications/presentation/providers/app_notification_utils_provider.dart';
import 'package:auto_parts/src/features/search/presentation/providers/search_products_provider.dart';
import 'package:auto_parts/src/features/search/presentation/views/widgets/product_widget.dart';
import 'package:auto_parts/src/features/search/presentation/views/widgets/select_company_sheet.dart';
import 'package:auto_parts/src/utils/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SearchScreen extends HookConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchText = useState('');
    final searchTextController = useTextEditingController();

    ref.read(appNotificationUtilsProvider).init();

    return AppScaffold(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: context.appLocalizations.autoParts,
            ),
            AppSpaces.v4,
            ref.watch(customersProvider).when(
                  data: (customers) {
                    final currentCustomerId =
                        ref.watch(authUserProvider).valueOrNull?.customerId;

                    final customer = customers
                        .where(
                          (element) => element.id == currentCustomerId,
                        )
                        .firstOrNull;

                    return AppText(
                      text: customer?.name ?? '',
                      style: context.textTheme.bodySmall,
                    );
                  },
                  error: (error, stackTrace) => const SizedBox(),
                  loading: SizedBox.new,
                ),
          ],
        ),
        actions: const [
          CartButton(),
        ],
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

                    final filter = ref.read(searchProductsFilterFilterProvider);

                    ref
                        .read(searchProductsFilterFilterProvider.notifier)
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
                                ref.read(searchProductsFilterFilterProvider);

                            ref
                                .read(
                                  searchProductsFilterFilterProvider.notifier,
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
              IconButton(
                onPressed: () {
                  showModalBottomSheet<void>(
                    isScrollControlled: true,
                    context: context,
                    builder: (context) {
                      return SelectCompanySheet(
                        selectedCompanies: ref
                            .read(searchProductsFilterFilterProvider)
                            .selectedCompanies,
                        onSelectedCompanies: (companies) {
                          // selectedCompanies.value = companies;
                          final filter =
                              ref.read(searchProductsFilterFilterProvider);

                          ref
                              .read(searchProductsFilterFilterProvider.notifier)
                              .updateFilter(
                                filter: filter.copyWith(
                                  selectedCompanies: companies,
                                ),
                              );
                        },
                      );
                    },
                  );
                },
                icon: Icon(
                  ref
                          .watch(searchProductsFilterFilterProvider)
                          .selectedCompanies
                          .isNotEmpty
                      ? Icons.filter_alt_off
                      : Icons.filter_alt_outlined,
                ),
              ),
            ],
          ),
          AppSpaces.v16,
          Expanded(
            child: ref.watch(searchProductsProvider).when(
                  error: (error, stackTrace) => const AppEmptyWidget(),
                  loading: AppLoader.new,
                  data: (products) {
                    return ListView.separated(
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];

                        return ProductWidget(
                          product: product,
                        );
                      },
                      separatorBuilder: (context, index) => AppSpaces.v12,
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }
}
