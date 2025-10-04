// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$orderFilterProviderHash() =>
    r'c634cc6ba5e579e602b2a918e383439389ebb3b6';

/// See also [OrderFilterProvider].
@ProviderFor(OrderFilterProvider)
final orderFilterProvider =
    NotifierProvider<OrderFilterProvider, OrderFilter>.internal(
  OrderFilterProvider.new,
  name: r'orderFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderFilterProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderFilterProvider = Notifier<OrderFilter>;
String _$orderProviderHash() => r'cdcab0eccf1da78c5b7270ae6eaa125663defbe9';

/// See also [OrderProvider].
@ProviderFor(OrderProvider)
final orderProvider =
    AutoDisposeAsyncNotifierProvider<OrderProvider, List<Order>>.internal(
  OrderProvider.new,
  name: r'orderProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderProvider = AutoDisposeAsyncNotifier<List<Order>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
