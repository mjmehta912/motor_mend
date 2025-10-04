// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ledger_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$ledgerFilterProviderHash() =>
    r'c7f402a6fd6cfaff99b23120906b4bbb90409684';

/// See also [LedgerFilterProvider].
@ProviderFor(LedgerFilterProvider)
final ledgerFilterProvider =
    AutoDisposeNotifierProvider<LedgerFilterProvider, LedgerFilter>.internal(
  LedgerFilterProvider.new,
  name: r'ledgerFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$ledgerFilterProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LedgerFilterProvider = AutoDisposeNotifier<LedgerFilter>;
String _$ledgerProviderHash() => r'2eb6f2a1533d4ba21af9bc288aaee2651dbb11be';

/// See also [LedgerProvider].
@ProviderFor(LedgerProvider)
final ledgerProvider =
    AutoDisposeAsyncNotifierProvider<LedgerProvider, List<Ledger>>.internal(
  LedgerProvider.new,
  name: r'ledgerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$ledgerProviderHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LedgerProvider = AutoDisposeAsyncNotifier<List<Ledger>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
