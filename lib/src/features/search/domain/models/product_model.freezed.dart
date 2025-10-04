// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Product _$ProductFromJson(Map<String, dynamic> json) {
  return _Product.fromJson(json);
}

/// @nodoc
mixin _$Product {
  @JsonKey(name: 'ICODE')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'ItemName', defaultValue: '')
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'PARTCODE', defaultValue: '')
  String get partNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'ItemCompany', defaultValue: '')
  String get companyName => throw _privateConstructorUsedError;
  @JsonKey(name: 'CartQty', defaultValue: 0)
  int get cartQnty => throw _privateConstructorUsedError;

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductCopyWith<Product> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCopyWith<$Res> {
  factory $ProductCopyWith(Product value, $Res Function(Product) then) =
      _$ProductCopyWithImpl<$Res, Product>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ICODE') String id,
      @JsonKey(name: 'ItemName', defaultValue: '') String name,
      @JsonKey(name: 'PARTCODE', defaultValue: '') String partNumber,
      @JsonKey(name: 'ItemCompany', defaultValue: '') String companyName,
      @JsonKey(name: 'CartQty', defaultValue: 0) int cartQnty});
}

/// @nodoc
class _$ProductCopyWithImpl<$Res, $Val extends Product>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? partNumber = null,
    Object? companyName = null,
    Object? cartQnty = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      partNumber: null == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String,
      companyName: null == companyName
          ? _value.companyName
          : companyName // ignore: cast_nullable_to_non_nullable
              as String,
      cartQnty: null == cartQnty
          ? _value.cartQnty
          : cartQnty // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductImplCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$$ProductImplCopyWith(
          _$ProductImpl value, $Res Function(_$ProductImpl) then) =
      __$$ProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ICODE') String id,
      @JsonKey(name: 'ItemName', defaultValue: '') String name,
      @JsonKey(name: 'PARTCODE', defaultValue: '') String partNumber,
      @JsonKey(name: 'ItemCompany', defaultValue: '') String companyName,
      @JsonKey(name: 'CartQty', defaultValue: 0) int cartQnty});
}

/// @nodoc
class __$$ProductImplCopyWithImpl<$Res>
    extends _$ProductCopyWithImpl<$Res, _$ProductImpl>
    implements _$$ProductImplCopyWith<$Res> {
  __$$ProductImplCopyWithImpl(
      _$ProductImpl _value, $Res Function(_$ProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? partNumber = null,
    Object? companyName = null,
    Object? cartQnty = null,
  }) {
    return _then(_$ProductImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      partNumber: null == partNumber
          ? _value.partNumber
          : partNumber // ignore: cast_nullable_to_non_nullable
              as String,
      companyName: null == companyName
          ? _value.companyName
          : companyName // ignore: cast_nullable_to_non_nullable
              as String,
      cartQnty: null == cartQnty
          ? _value.cartQnty
          : cartQnty // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductImpl implements _Product {
  const _$ProductImpl(
      {@JsonKey(name: 'ICODE') required this.id,
      @JsonKey(name: 'ItemName', defaultValue: '') required this.name,
      @JsonKey(name: 'PARTCODE', defaultValue: '') required this.partNumber,
      @JsonKey(name: 'ItemCompany', defaultValue: '') required this.companyName,
      @JsonKey(name: 'CartQty', defaultValue: 0) required this.cartQnty});

  factory _$ProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductImplFromJson(json);

  @override
  @JsonKey(name: 'ICODE')
  final String id;
  @override
  @JsonKey(name: 'ItemName', defaultValue: '')
  final String name;
  @override
  @JsonKey(name: 'PARTCODE', defaultValue: '')
  final String partNumber;
  @override
  @JsonKey(name: 'ItemCompany', defaultValue: '')
  final String companyName;
  @override
  @JsonKey(name: 'CartQty', defaultValue: 0)
  final int cartQnty;

  @override
  String toString() {
    return 'Product(id: $id, name: $name, partNumber: $partNumber, companyName: $companyName, cartQnty: $cartQnty)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.partNumber, partNumber) ||
                other.partNumber == partNumber) &&
            (identical(other.companyName, companyName) ||
                other.companyName == companyName) &&
            (identical(other.cartQnty, cartQnty) ||
                other.cartQnty == cartQnty));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, partNumber, companyName, cartQnty);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      __$$ProductImplCopyWithImpl<_$ProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductImplToJson(
      this,
    );
  }
}

abstract class _Product implements Product {
  const factory _Product(
      {@JsonKey(name: 'ICODE') required final String id,
      @JsonKey(name: 'ItemName', defaultValue: '') required final String name,
      @JsonKey(name: 'PARTCODE', defaultValue: '')
      required final String partNumber,
      @JsonKey(name: 'ItemCompany', defaultValue: '')
      required final String companyName,
      @JsonKey(name: 'CartQty', defaultValue: 0)
      required final int cartQnty}) = _$ProductImpl;

  factory _Product.fromJson(Map<String, dynamic> json) = _$ProductImpl.fromJson;

  @override
  @JsonKey(name: 'ICODE')
  String get id;
  @override
  @JsonKey(name: 'ItemName', defaultValue: '')
  String get name;
  @override
  @JsonKey(name: 'PARTCODE', defaultValue: '')
  String get partNumber;
  @override
  @JsonKey(name: 'ItemCompany', defaultValue: '')
  String get companyName;
  @override
  @JsonKey(name: 'CartQty', defaultValue: 0)
  int get cartQnty;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
