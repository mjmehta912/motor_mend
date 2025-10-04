// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$InvoiceDetails {
  String get id => throw _privateConstructorUsedError;
  String get invoiceNumber => throw _privateConstructorUsedError;
  String? get invoiceDate => throw _privateConstructorUsedError;
  String get amount => throw _privateConstructorUsedError;
  List<InvoiceProduct> get products => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceDetailsCopyWith<InvoiceDetails> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceDetailsCopyWith<$Res> {
  factory $InvoiceDetailsCopyWith(
          InvoiceDetails value, $Res Function(InvoiceDetails) then) =
      _$InvoiceDetailsCopyWithImpl<$Res, InvoiceDetails>;
  @useResult
  $Res call(
      {String id,
      String invoiceNumber,
      String? invoiceDate,
      String amount,
      List<InvoiceProduct> products});
}

/// @nodoc
class _$InvoiceDetailsCopyWithImpl<$Res, $Val extends InvoiceDetails>
    implements $InvoiceDetailsCopyWith<$Res> {
  _$InvoiceDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNumber = null,
    Object? invoiceDate = freezed,
    Object? amount = null,
    Object? products = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceDate: freezed == invoiceDate
          ? _value.invoiceDate
          : invoiceDate // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      products: null == products
          ? _value.products
          : products // ignore: cast_nullable_to_non_nullable
              as List<InvoiceProduct>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceDetailsImplCopyWith<$Res>
    implements $InvoiceDetailsCopyWith<$Res> {
  factory _$$InvoiceDetailsImplCopyWith(_$InvoiceDetailsImpl value,
          $Res Function(_$InvoiceDetailsImpl) then) =
      __$$InvoiceDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String invoiceNumber,
      String? invoiceDate,
      String amount,
      List<InvoiceProduct> products});
}

/// @nodoc
class __$$InvoiceDetailsImplCopyWithImpl<$Res>
    extends _$InvoiceDetailsCopyWithImpl<$Res, _$InvoiceDetailsImpl>
    implements _$$InvoiceDetailsImplCopyWith<$Res> {
  __$$InvoiceDetailsImplCopyWithImpl(
      _$InvoiceDetailsImpl _value, $Res Function(_$InvoiceDetailsImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceNumber = null,
    Object? invoiceDate = freezed,
    Object? amount = null,
    Object? products = null,
  }) {
    return _then(_$InvoiceDetailsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceDate: freezed == invoiceDate
          ? _value.invoiceDate
          : invoiceDate // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
      products: null == products
          ? _value._products
          : products // ignore: cast_nullable_to_non_nullable
              as List<InvoiceProduct>,
    ));
  }
}

/// @nodoc

class _$InvoiceDetailsImpl implements _InvoiceDetails {
  const _$InvoiceDetailsImpl(
      {required this.id,
      required this.invoiceNumber,
      this.invoiceDate,
      required this.amount,
      required final List<InvoiceProduct> products})
      : _products = products;

  @override
  final String id;
  @override
  final String invoiceNumber;
  @override
  final String? invoiceDate;
  @override
  final String amount;
  final List<InvoiceProduct> _products;
  @override
  List<InvoiceProduct> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  @override
  String toString() {
    return 'InvoiceDetails(id: $id, invoiceNumber: $invoiceNumber, invoiceDate: $invoiceDate, amount: $amount, products: $products)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceDetailsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.invoiceDate, invoiceDate) ||
                other.invoiceDate == invoiceDate) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            const DeepCollectionEquality().equals(other._products, _products));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, invoiceNumber, invoiceDate,
      amount, const DeepCollectionEquality().hash(_products));

  /// Create a copy of InvoiceDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceDetailsImplCopyWith<_$InvoiceDetailsImpl> get copyWith =>
      __$$InvoiceDetailsImplCopyWithImpl<_$InvoiceDetailsImpl>(
          this, _$identity);
}

abstract class _InvoiceDetails implements InvoiceDetails {
  const factory _InvoiceDetails(
      {required final String id,
      required final String invoiceNumber,
      final String? invoiceDate,
      required final String amount,
      required final List<InvoiceProduct> products}) = _$InvoiceDetailsImpl;

  @override
  String get id;
  @override
  String get invoiceNumber;
  @override
  String? get invoiceDate;
  @override
  String get amount;
  @override
  List<InvoiceProduct> get products;

  /// Create a copy of InvoiceDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceDetailsImplCopyWith<_$InvoiceDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InvoiceProduct _$InvoiceProductFromJson(Map<String, dynamic> json) {
  return _InvoiceProduct.fromJson(json);
}

/// @nodoc
mixin _$InvoiceProduct {
  @JsonKey(name: 'itemName', defaultValue: '')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'partCode', defaultValue: '')
  String get partCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'qty', defaultValue: '')
  String get qnty => throw _privateConstructorUsedError;
  @JsonKey(name: 'unit', defaultValue: '')
  String get unit => throw _privateConstructorUsedError;
  @JsonKey(name: 'rate', defaultValue: '')
  String get rate => throw _privateConstructorUsedError;
  @JsonKey(name: 'amount', defaultValue: '')
  String get amount => throw _privateConstructorUsedError;

  /// Serializes this InvoiceProduct to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceProductCopyWith<InvoiceProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceProductCopyWith<$Res> {
  factory $InvoiceProductCopyWith(
          InvoiceProduct value, $Res Function(InvoiceProduct) then) =
      _$InvoiceProductCopyWithImpl<$Res, InvoiceProduct>;
  @useResult
  $Res call(
      {@JsonKey(name: 'itemName', defaultValue: '') String name,
      @JsonKey(name: 'partCode', defaultValue: '') String partCode,
      @JsonKey(name: 'qty', defaultValue: '') String qnty,
      @JsonKey(name: 'unit', defaultValue: '') String unit,
      @JsonKey(name: 'rate', defaultValue: '') String rate,
      @JsonKey(name: 'amount', defaultValue: '') String amount});
}

/// @nodoc
class _$InvoiceProductCopyWithImpl<$Res, $Val extends InvoiceProduct>
    implements $InvoiceProductCopyWith<$Res> {
  _$InvoiceProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? partCode = null,
    Object? qnty = null,
    Object? unit = null,
    Object? rate = null,
    Object? amount = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      partCode: null == partCode
          ? _value.partCode
          : partCode // ignore: cast_nullable_to_non_nullable
              as String,
      qnty: null == qnty
          ? _value.qnty
          : qnty // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceProductImplCopyWith<$Res>
    implements $InvoiceProductCopyWith<$Res> {
  factory _$$InvoiceProductImplCopyWith(_$InvoiceProductImpl value,
          $Res Function(_$InvoiceProductImpl) then) =
      __$$InvoiceProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'itemName', defaultValue: '') String name,
      @JsonKey(name: 'partCode', defaultValue: '') String partCode,
      @JsonKey(name: 'qty', defaultValue: '') String qnty,
      @JsonKey(name: 'unit', defaultValue: '') String unit,
      @JsonKey(name: 'rate', defaultValue: '') String rate,
      @JsonKey(name: 'amount', defaultValue: '') String amount});
}

/// @nodoc
class __$$InvoiceProductImplCopyWithImpl<$Res>
    extends _$InvoiceProductCopyWithImpl<$Res, _$InvoiceProductImpl>
    implements _$$InvoiceProductImplCopyWith<$Res> {
  __$$InvoiceProductImplCopyWithImpl(
      _$InvoiceProductImpl _value, $Res Function(_$InvoiceProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? partCode = null,
    Object? qnty = null,
    Object? unit = null,
    Object? rate = null,
    Object? amount = null,
  }) {
    return _then(_$InvoiceProductImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      partCode: null == partCode
          ? _value.partCode
          : partCode // ignore: cast_nullable_to_non_nullable
              as String,
      qnty: null == qnty
          ? _value.qnty
          : qnty // ignore: cast_nullable_to_non_nullable
              as String,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceProductImpl implements _InvoiceProduct {
  const _$InvoiceProductImpl(
      {@JsonKey(name: 'itemName', defaultValue: '') required this.name,
      @JsonKey(name: 'partCode', defaultValue: '') required this.partCode,
      @JsonKey(name: 'qty', defaultValue: '') required this.qnty,
      @JsonKey(name: 'unit', defaultValue: '') required this.unit,
      @JsonKey(name: 'rate', defaultValue: '') required this.rate,
      @JsonKey(name: 'amount', defaultValue: '') required this.amount});

  factory _$InvoiceProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceProductImplFromJson(json);

  @override
  @JsonKey(name: 'itemName', defaultValue: '')
  final String name;
  @override
  @JsonKey(name: 'partCode', defaultValue: '')
  final String partCode;
  @override
  @JsonKey(name: 'qty', defaultValue: '')
  final String qnty;
  @override
  @JsonKey(name: 'unit', defaultValue: '')
  final String unit;
  @override
  @JsonKey(name: 'rate', defaultValue: '')
  final String rate;
  @override
  @JsonKey(name: 'amount', defaultValue: '')
  final String amount;

  @override
  String toString() {
    return 'InvoiceProduct(name: $name, partCode: $partCode, qnty: $qnty, unit: $unit, rate: $rate, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceProductImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.partCode, partCode) ||
                other.partCode == partCode) &&
            (identical(other.qnty, qnty) || other.qnty == qnty) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, partCode, qnty, unit, rate, amount);

  /// Create a copy of InvoiceProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceProductImplCopyWith<_$InvoiceProductImpl> get copyWith =>
      __$$InvoiceProductImplCopyWithImpl<_$InvoiceProductImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceProductImplToJson(
      this,
    );
  }
}

abstract class _InvoiceProduct implements InvoiceProduct {
  const factory _InvoiceProduct(
      {@JsonKey(name: 'itemName', defaultValue: '') required final String name,
      @JsonKey(name: 'partCode', defaultValue: '')
      required final String partCode,
      @JsonKey(name: 'qty', defaultValue: '') required final String qnty,
      @JsonKey(name: 'unit', defaultValue: '') required final String unit,
      @JsonKey(name: 'rate', defaultValue: '') required final String rate,
      @JsonKey(name: 'amount', defaultValue: '')
      required final String amount}) = _$InvoiceProductImpl;

  factory _InvoiceProduct.fromJson(Map<String, dynamic> json) =
      _$InvoiceProductImpl.fromJson;

  @override
  @JsonKey(name: 'itemName', defaultValue: '')
  String get name;
  @override
  @JsonKey(name: 'partCode', defaultValue: '')
  String get partCode;
  @override
  @JsonKey(name: 'qty', defaultValue: '')
  String get qnty;
  @override
  @JsonKey(name: 'unit', defaultValue: '')
  String get unit;
  @override
  @JsonKey(name: 'rate', defaultValue: '')
  String get rate;
  @override
  @JsonKey(name: 'amount', defaultValue: '')
  String get amount;

  /// Create a copy of InvoiceProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceProductImplCopyWith<_$InvoiceProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
