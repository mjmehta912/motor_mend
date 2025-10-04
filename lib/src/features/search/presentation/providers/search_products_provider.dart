import 'package:auto_parts/src/features/auth/presentation/providers/auth_user_provider.dart';
import 'package:auto_parts/src/features/search/domain/models/product_model.dart';
import 'package:auto_parts/src/features/search/domain/models/search_products_filter_model.dart';
import 'package:auto_parts/src/features/search/domain/repositories/search_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_products_provider.g.dart';

@Riverpod(keepAlive: true)
class SearchProductsFilterFilterProvider
    extends _$SearchProductsFilterFilterProvider {
  @override
  SearchProductsFilter build() {
    return const SearchProductsFilter(
      searchText: '',
      selectedCompanies: [],
    );
  }

  // ignore: use_setters_to_change_properties
  void updateFilter({
    required SearchProductsFilter filter,
  }) {
    state = filter;
  }
}

@riverpod
class SearchProductsProvider extends _$SearchProductsProvider {
  @override
  FutureOr<List<Product>> build() async {
    ref
      ..watch(authUserProvider)
      ..watch(searchProductsFilterFilterProvider);

    return _fetchProducts();
  }

  Future<List<Product>> _fetchProducts() async {
    final productsRepo = ref.read(searchRepositoryProvider);

    final filter = ref.read(searchProductsFilterFilterProvider);

    final searchText = filter.searchText;
    final selectedCompanies = filter.selectedCompanies;

    final eitherType =
        await productsRepo.fetchProducts(searchText, selectedCompanies);

    return eitherType.fold(
      (exception) => throw exception,
      (response) {
        return response;
      },
    );
  }

  void updateCartQnty({
    required String id,
    required int qnty,
  }) {
    final products = state.valueOrNull?.toList() ?? <Product>[];

    final index = products.indexWhere((element) => element.id == id);

    if (index != -1) {
      products[index] = products[index].copyWith(cartQnty: qnty);
    }

    state = AsyncData(products);
  }

  void clearCart() {
    final products = state.valueOrNull?.toList() ?? <Product>[];

    for (var i = 0; i < products.length; i++) {
      products[i] = products[i].copyWith(cartQnty: 0);
    }

    state = AsyncData(products);
  }
}
