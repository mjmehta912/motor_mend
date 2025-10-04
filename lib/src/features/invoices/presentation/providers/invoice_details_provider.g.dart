// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_details_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$invoiceDetailsProviderHash() =>
    r'227c83472285b08f56d828aeb5e1ae35030bd4b6';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$InvoiceDetailsProvider
    extends BuildlessAutoDisposeAsyncNotifier<InvoiceDetails> {
  late final Invoice invoice;

  FutureOr<InvoiceDetails> build(
    Invoice invoice,
  );
}

/// See also [InvoiceDetailsProvider].
@ProviderFor(InvoiceDetailsProvider)
const invoiceDetailsProvider = InvoiceDetailsProviderFamily();

/// See also [InvoiceDetailsProvider].
class InvoiceDetailsProviderFamily extends Family<AsyncValue<InvoiceDetails>> {
  /// See also [InvoiceDetailsProvider].
  const InvoiceDetailsProviderFamily();

  /// See also [InvoiceDetailsProvider].
  InvoiceDetailsProviderProvider call(
    Invoice invoice,
  ) {
    return InvoiceDetailsProviderProvider(
      invoice,
    );
  }

  @override
  InvoiceDetailsProviderProvider getProviderOverride(
    covariant InvoiceDetailsProviderProvider provider,
  ) {
    return call(
      provider.invoice,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'invoiceDetailsProvider';
}

/// See also [InvoiceDetailsProvider].
class InvoiceDetailsProviderProvider
    extends AutoDisposeAsyncNotifierProviderImpl<InvoiceDetailsProvider,
        InvoiceDetails> {
  /// See also [InvoiceDetailsProvider].
  InvoiceDetailsProviderProvider(
    Invoice invoice,
  ) : this._internal(
          () => InvoiceDetailsProvider()..invoice = invoice,
          from: invoiceDetailsProvider,
          name: r'invoiceDetailsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$invoiceDetailsProviderHash,
          dependencies: InvoiceDetailsProviderFamily._dependencies,
          allTransitiveDependencies:
              InvoiceDetailsProviderFamily._allTransitiveDependencies,
          invoice: invoice,
        );

  InvoiceDetailsProviderProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.invoice,
  }) : super.internal();

  final Invoice invoice;

  @override
  FutureOr<InvoiceDetails> runNotifierBuild(
    covariant InvoiceDetailsProvider notifier,
  ) {
    return notifier.build(
      invoice,
    );
  }

  @override
  Override overrideWith(InvoiceDetailsProvider Function() create) {
    return ProviderOverride(
      origin: this,
      override: InvoiceDetailsProviderProvider._internal(
        () => create()..invoice = invoice,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        invoice: invoice,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<InvoiceDetailsProvider,
      InvoiceDetails> createElement() {
    return _InvoiceDetailsProviderProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is InvoiceDetailsProviderProvider && other.invoice == invoice;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, invoice.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin InvoiceDetailsProviderRef
    on AutoDisposeAsyncNotifierProviderRef<InvoiceDetails> {
  /// The parameter `invoice` of this provider.
  Invoice get invoice;
}

class _InvoiceDetailsProviderProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<InvoiceDetailsProvider,
        InvoiceDetails> with InvoiceDetailsProviderRef {
  _InvoiceDetailsProviderProviderElement(super.provider);

  @override
  Invoice get invoice => (origin as InvoiceDetailsProviderProvider).invoice;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
