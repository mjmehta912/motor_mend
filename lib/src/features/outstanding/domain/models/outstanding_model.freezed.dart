// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outstanding_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Outstanding _$OutstandingFromJson(Map<String, dynamic> json) {
  return _Outstanding.fromJson(json);
}

/// @nodoc
mixin _$Outstanding {
  @JsonKey(name: 'Date', defaultValue: '')
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'INVNO', defaultValue: '')
  String get invoiceNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'AMOUNT', defaultValue: 0)
  num get total => throw _privateConstructorUsedError;
  @JsonKey(name: 'OUTSTANDING', defaultValue: 0)
  num get outstanding => throw _privateConstructorUsedError;

  /// Serializes this Outstanding to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Outstanding
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OutstandingCopyWith<Outstanding> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OutstandingCopyWith<$Res> {
  factory $OutstandingCopyWith(
          Outstanding value, $Res Function(Outstanding) then) =
      _$OutstandingCopyWithImpl<$Res, Outstanding>;
  @useResult
  $Res call(
      {@JsonKey(name: 'Date', defaultValue: '') String date,
      @JsonKey(name: 'INVNO', defaultValue: '') String invoiceNumber,
      @JsonKey(name: 'AMOUNT', defaultValue: 0) num total,
      @JsonKey(name: 'OUTSTANDING', defaultValue: 0) num outstanding});
}

/// @nodoc
class _$OutstandingCopyWithImpl<$Res, $Val extends Outstanding>
    implements $OutstandingCopyWith<$Res> {
  _$OutstandingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Outstanding
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? invoiceNumber = null,
    Object? total = null,
    Object? outstanding = null,
  }) {
    return _then(_value.copyWith(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as num,
      outstanding: null == outstanding
          ? _value.outstanding
          : outstanding // ignore: cast_nullable_to_non_nullable
              as num,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OutstandingImplCopyWith<$Res>
    implements $OutstandingCopyWith<$Res> {
  factory _$$OutstandingImplCopyWith(
          _$OutstandingImpl value, $Res Function(_$OutstandingImpl) then) =
      __$$OutstandingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'Date', defaultValue: '') String date,
      @JsonKey(name: 'INVNO', defaultValue: '') String invoiceNumber,
      @JsonKey(name: 'AMOUNT', defaultValue: 0) num total,
      @JsonKey(name: 'OUTSTANDING', defaultValue: 0) num outstanding});
}

/// @nodoc
class __$$OutstandingImplCopyWithImpl<$Res>
    extends _$OutstandingCopyWithImpl<$Res, _$OutstandingImpl>
    implements _$$OutstandingImplCopyWith<$Res> {
  __$$OutstandingImplCopyWithImpl(
      _$OutstandingImpl _value, $Res Function(_$OutstandingImpl) _then)
      : super(_value, _then);

  /// Create a copy of Outstanding
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? invoiceNumber = null,
    Object? total = null,
    Object? outstanding = null,
  }) {
    return _then(_$OutstandingImpl(
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as num,
      outstanding: null == outstanding
          ? _value.outstanding
          : outstanding // ignore: cast_nullable_to_non_nullable
              as num,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OutstandingImpl implements _Outstanding {
  const _$OutstandingImpl(
      {@JsonKey(name: 'Date', defaultValue: '') required this.date,
      @JsonKey(name: 'INVNO', defaultValue: '') required this.invoiceNumber,
      @JsonKey(name: 'AMOUNT', defaultValue: 0) required this.total,
      @JsonKey(name: 'OUTSTANDING', defaultValue: 0)
      required this.outstanding});

  factory _$OutstandingImpl.fromJson(Map<String, dynamic> json) =>
      _$$OutstandingImplFromJson(json);

  @override
  @JsonKey(name: 'Date', defaultValue: '')
  final String date;
  @override
  @JsonKey(name: 'INVNO', defaultValue: '')
  final String invoiceNumber;
  @override
  @JsonKey(name: 'AMOUNT', defaultValue: 0)
  final num total;
  @override
  @JsonKey(name: 'OUTSTANDING', defaultValue: 0)
  final num outstanding;

  @override
  String toString() {
    return 'Outstanding(date: $date, invoiceNumber: $invoiceNumber, total: $total, outstanding: $outstanding)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OutstandingImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.outstanding, outstanding) ||
                other.outstanding == outstanding));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, date, invoiceNumber, total, outstanding);

  /// Create a copy of Outstanding
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OutstandingImplCopyWith<_$OutstandingImpl> get copyWith =>
      __$$OutstandingImplCopyWithImpl<_$OutstandingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OutstandingImplToJson(
      this,
    );
  }
}

abstract class _Outstanding implements Outstanding {
  const factory _Outstanding(
      {@JsonKey(name: 'Date', defaultValue: '') required final String date,
      @JsonKey(name: 'INVNO', defaultValue: '')
      required final String invoiceNumber,
      @JsonKey(name: 'AMOUNT', defaultValue: 0) required final num total,
      @JsonKey(name: 'OUTSTANDING', defaultValue: 0)
      required final num outstanding}) = _$OutstandingImpl;

  factory _Outstanding.fromJson(Map<String, dynamic> json) =
      _$OutstandingImpl.fromJson;

  @override
  @JsonKey(name: 'Date', defaultValue: '')
  String get date;
  @override
  @JsonKey(name: 'INVNO', defaultValue: '')
  String get invoiceNumber;
  @override
  @JsonKey(name: 'AMOUNT', defaultValue: 0)
  num get total;
  @override
  @JsonKey(name: 'OUTSTANDING', defaultValue: 0)
  num get outstanding;

  /// Create a copy of Outstanding
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OutstandingImplCopyWith<_$OutstandingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
