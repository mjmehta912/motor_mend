// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_stock_rate_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductStockRate _$ProductStockRateFromJson(Map<String, dynamic> json) {
  return _ProductStockRate.fromJson(json);
}

/// @nodoc
mixin _$ProductStockRate {
  @JsonKey(name: 'PARTCODE', defaultValue: '')
  String get partCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'ItemName', defaultValue: '')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'ItemCompany', defaultValue: '')
  String get companyName => throw _privateConstructorUsedError;
  @JsonKey(name: 'SalesRate', defaultValue: 0)
  num get rate => throw _privateConstructorUsedError;
  @JsonKey(name: 'Stock', defaultValue: 0)
  num get stock => throw _privateConstructorUsedError;
  @JsonKey(name: 'Unit', defaultValue: '')
  String get unit => throw _privateConstructorUsedError;

  /// Serializes this ProductStockRate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProductStockRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductStockRateCopyWith<ProductStockRate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductStockRateCopyWith<$Res> {
  factory $ProductStockRateCopyWith(
          ProductStockRate value, $Res Function(ProductStockRate) then) =
      _$ProductStockRateCopyWithImpl<$Res, ProductStockRate>;
  @useResult
  $Res call(
      {@JsonKey(name: 'PARTCODE', defaultValue: '') String partCode,
      @JsonKey(name: 'ItemName', defaultValue: '') String name,
      @JsonKey(name: 'ItemCompany', defaultValue: '') String companyName,
      @JsonKey(name: 'SalesRate', defaultValue: 0) num rate,
      @JsonKey(name: 'Stock', defaultValue: 0) num stock,
      @JsonKey(name: 'Unit', defaultValue: '') String unit});
}

/// @nodoc
class _$ProductStockRateCopyWithImpl<$Res, $Val extends ProductStockRate>
    implements $ProductStockRateCopyWith<$Res> {
  _$ProductStockRateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductStockRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partCode = null,
    Object? name = null,
    Object? companyName = null,
    Object? rate = null,
    Object? stock = null,
    Object? unit = null,
  }) {
    return _then(_value.copyWith(
      partCode: null == partCode
          ? _value.partCode
          : partCode // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      companyName: null == companyName
          ? _value.companyName
          : companyName // ignore: cast_nullable_to_non_nullable
              as String,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as num,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as num,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductStockRateImplCopyWith<$Res>
    implements $ProductStockRateCopyWith<$Res> {
  factory _$$ProductStockRateImplCopyWith(_$ProductStockRateImpl value,
          $Res Function(_$ProductStockRateImpl) then) =
      __$$ProductStockRateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'PARTCODE', defaultValue: '') String partCode,
      @JsonKey(name: 'ItemName', defaultValue: '') String name,
      @JsonKey(name: 'ItemCompany', defaultValue: '') String companyName,
      @JsonKey(name: 'SalesRate', defaultValue: 0) num rate,
      @JsonKey(name: 'Stock', defaultValue: 0) num stock,
      @JsonKey(name: 'Unit', defaultValue: '') String unit});
}

/// @nodoc
class __$$ProductStockRateImplCopyWithImpl<$Res>
    extends _$ProductStockRateCopyWithImpl<$Res, _$ProductStockRateImpl>
    implements _$$ProductStockRateImplCopyWith<$Res> {
  __$$ProductStockRateImplCopyWithImpl(_$ProductStockRateImpl _value,
      $Res Function(_$ProductStockRateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProductStockRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partCode = null,
    Object? name = null,
    Object? companyName = null,
    Object? rate = null,
    Object? stock = null,
    Object? unit = null,
  }) {
    return _then(_$ProductStockRateImpl(
      partCode: null == partCode
          ? _value.partCode
          : partCode // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      companyName: null == companyName
          ? _value.companyName
          : companyName // ignore: cast_nullable_to_non_nullable
              as String,
      rate: null == rate
          ? _value.rate
          : rate // ignore: cast_nullable_to_non_nullable
              as num,
      stock: null == stock
          ? _value.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as num,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductStockRateImpl implements _ProductStockRate {
  const _$ProductStockRateImpl(
      {@JsonKey(name: 'PARTCODE', defaultValue: '') required this.partCode,
      @JsonKey(name: 'ItemName', defaultValue: '') required this.name,
      @JsonKey(name: 'ItemCompany', defaultValue: '') required this.companyName,
      @JsonKey(name: 'SalesRate', defaultValue: 0) required this.rate,
      @JsonKey(name: 'Stock', defaultValue: 0) required this.stock,
      @JsonKey(name: 'Unit', defaultValue: '') required this.unit});

  factory _$ProductStockRateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductStockRateImplFromJson(json);

  @override
  @JsonKey(name: 'PARTCODE', defaultValue: '')
  final String partCode;
  @override
  @JsonKey(name: 'ItemName', defaultValue: '')
  final String name;
  @override
  @JsonKey(name: 'ItemCompany', defaultValue: '')
  final String companyName;
  @override
  @JsonKey(name: 'SalesRate', defaultValue: 0)
  final num rate;
  @override
  @JsonKey(name: 'Stock', defaultValue: 0)
  final num stock;
  @override
  @JsonKey(name: 'Unit', defaultValue: '')
  final String unit;

  @override
  String toString() {
    return 'ProductStockRate(partCode: $partCode, name: $name, companyName: $companyName, rate: $rate, stock: $stock, unit: $unit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductStockRateImpl &&
            (identical(other.partCode, partCode) ||
                other.partCode == partCode) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.rate, rate) || other.rate == rate) &&
            (identical(other.stock, stock) || other.stock == stock) &&
            (identical(other.unit, unit) || other.unit == unit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, partCode, name, companyName, rate, stock, unit);

  /// Create a copy of ProductStockRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductStockRateImplCopyWith<_$ProductStockRateImpl> get copyWith =>
      __$$ProductStockRateImplCopyWithImpl<_$ProductStockRateImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductStockRateImplToJson(
      this,
    );
  }
}

abstract class _ProductStockRate implements ProductStockRate {
  const factory _ProductStockRate(
      {@JsonKey(name: 'PARTCODE', defaultValue: '')
      required final String partCode,
      @JsonKey(name: 'ItemName', defaultValue: '') required final String name,
      @JsonKey(name: 'ItemCompany', defaultValue: '')
      required final String companyName,
      @JsonKey(name: 'SalesRate', defaultValue: 0) required final num rate,
      @JsonKey(name: 'Stock', defaultValue: 0) required final num stock,
      @JsonKey(name: 'Unit', defaultValue: '')
      required final String unit}) = _$ProductStockRateImpl;

  factory _ProductStockRate.fromJson(Map<String, dynamic> json) =
      _$ProductStockRateImpl.fromJson;

  @override
  @JsonKey(name: 'PARTCODE', defaultValue: '')
  String get partCode;
  @override
  @JsonKey(name: 'ItemName', defaultValue: '')
  String get name;
  @override
  @JsonKey(name: 'ItemCompany', defaultValue: '')
  String get companyName;
  @override
  @JsonKey(name: 'SalesRate', defaultValue: 0)
  num get rate;
  @override
  @JsonKey(name: 'Stock', defaultValue: 0)
  num get stock;
  @override
  @JsonKey(name: 'Unit', defaultValue: '')
  String get unit;

  /// Create a copy of ProductStockRate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductStockRateImplCopyWith<_$ProductStockRateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
