// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_products_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$searchProductsFilterFilterProviderHash() =>
    r'78b959bf85a3de32e7c20912b9fd90ec55445945';

/// See also [SearchProductsFilterFilterProvider].
@ProviderFor(SearchProductsFilterFilterProvider)
final searchProductsFilterFilterProvider = NotifierProvider<
    SearchProductsFilterFilterProvider, SearchProductsFilter>.internal(
  SearchProductsFilterFilterProvider.new,
  name: r'searchProductsFilterFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$searchProductsFilterFilterProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SearchProductsFilterFilterProvider = Notifier<SearchProductsFilter>;
String _$searchProductsProviderHash() =>
    r'a06ecd9fd438977fc5a1fe0ca6982042d16bd153';

/// See also [SearchProductsProvider].
@ProviderFor(SearchProductsProvider)
final searchProductsProvider = AutoDisposeAsyncNotifierProvider<
    SearchProductsProvider, List<Product>>.internal(
  SearchProductsProvider.new,
  name: r'searchProductsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$searchProductsProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SearchProductsProvider = AutoDisposeAsyncNotifier<List<Product>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
