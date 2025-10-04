import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/product_stock_rate/domain/product_stock_rate/product_stock_rate_model.dart';
import 'package:auto_parts/src/features/product_stock_rate/domain/product_stock_rate_filter/product_stock_rate_filter_model.dart';
import 'package:auto_parts/src/features/product_stock_rate/domain/repositories/product_stock_rate_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_stock_rate_provider.g.dart';

@Riverpod(keepAlive: true)
class ProductStockRateFilterProvider extends _$ProductStockRateFilterProvider {
  @override
  ProductStockRateFilter build() {
    return const ProductStockRateFilter(
      searchText: '',
      selectedCompanies: [],
    );
  }

  // ignore: use_setters_to_change_properties
  void updateFilter({
    required ProductStockRateFilter filter,
  }) {
    state = filter;
  }
}

@riverpod
class ProductStockRateProvider extends _$ProductStockRateProvider {
  int _page = 1;
  bool _hasMore = true;

  @override
  FutureOr<List<ProductStockRate>> build() async {
    ref
      ..watch(authUserProvider)
      ..watch(productStockRateFilterProvider);

    _page = 1;
    _hasMore = true;

    state = const AsyncData([]);

    state = const AsyncLoading();

    return _fetchProducts();
  }

  Future<List<ProductStockRate>> _fetchProducts() async {
    final productsRepo = ref.read(productStockRateRepositoryProvider);

    final filter = ref.read(productStockRateFilterProvider);

    final searchText = filter.searchText;
    // final selectedCompanies = filter.selectedCompanies;

    final eitherType = await productsRepo.fetchProducts(
      searchText,
      _page,
    );

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        if (response.isEmpty) {
          _hasMore = false;
        }

        return [
          ...state.valueOrNull ?? [],
          ...response,
        ];
      },
    );
  }

  bool getHasMore() => _hasMore;

  Future<void> loadMore() async {
    if (!_hasMore) return;

    _page++;
    state = AsyncData(await _fetchProducts());
  }
}
