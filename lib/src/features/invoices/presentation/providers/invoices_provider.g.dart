// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoices_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$invoicesFilterProviderHash() =>
    r'10bcbdf851e8b2b72419a6ac568140b6a685ba05';

/// See also [InvoicesFilterProvider].
@ProviderFor(InvoicesFilterProvider)
final invoicesFilterProvider = AutoDisposeNotifierProvider<
    InvoicesFilterProvider, InvoicesFilter>.internal(
  InvoicesFilterProvider.new,
  name: r'invoicesFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$invoicesFilterProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$InvoicesFilterProvider = AutoDisposeNotifier<InvoicesFilter>;
String _$invoicesProviderHash() => r'242a92f60645b3487081ff279db20f7f143f781f';

/// See also [InvoicesProvider].
@ProviderFor(InvoicesProvider)
final invoicesProvider =
    AutoDisposeAsyncNotifierProvider<InvoicesProvider, List<Invoice>>.internal(
  InvoicesProvider.new,
  name: r'invoicesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$invoicesProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$InvoicesProvider = AutoDisposeAsyncNotifier<List<Invoice>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
