// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_filter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OrderFilter {
  String get seCode => throw _privateConstructorUsedError;
  DateTime get fromDate => throw _privateConstructorUsedError;
  DateTime get toDate => throw _privateConstructorUsedError;
  int? get status => throw _privateConstructorUsedError;

  /// Create a copy of OrderFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderFilterCopyWith<OrderFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderFilterCopyWith<$Res> {
  factory $OrderFilterCopyWith(
          OrderFilter value, $Res Function(OrderFilter) then) =
      _$OrderFilterCopyWithImpl<$Res, OrderFilter>;
  @useResult
  $Res call({String seCode, DateTime fromDate, DateTime toDate, int? status});
}

/// @nodoc
class _$OrderFilterCopyWithImpl<$Res, $Val extends OrderFilter>
    implements $OrderFilterCopyWith<$Res> {
  _$OrderFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? seCode = null,
    Object? fromDate = null,
    Object? toDate = null,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      seCode: null == seCode
          ? _value.seCode
          : seCode // ignore: cast_nullable_to_non_nullable
              as String,
      fromDate: null == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      toDate: null == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OrderFilterImplCopyWith<$Res>
    implements $OrderFilterCopyWith<$Res> {
  factory _$$OrderFilterImplCopyWith(
          _$OrderFilterImpl value, $Res Function(_$OrderFilterImpl) then) =
      __$$OrderFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String seCode, DateTime fromDate, DateTime toDate, int? status});
}

/// @nodoc
class __$$OrderFilterImplCopyWithImpl<$Res>
    extends _$OrderFilterCopyWithImpl<$Res, _$OrderFilterImpl>
    implements _$$OrderFilterImplCopyWith<$Res> {
  __$$OrderFilterImplCopyWithImpl(
      _$OrderFilterImpl _value, $Res Function(_$OrderFilterImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? seCode = null,
    Object? fromDate = null,
    Object? toDate = null,
    Object? status = freezed,
  }) {
    return _then(_$OrderFilterImpl(
      seCode: null == seCode
          ? _value.seCode
          : seCode // ignore: cast_nullable_to_non_nullable
              as String,
      fromDate: null == fromDate
          ? _value.fromDate
          : fromDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      toDate: null == toDate
          ? _value.toDate
          : toDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$OrderFilterImpl implements _OrderFilter {
  const _$OrderFilterImpl(
      {required this.seCode,
      required this.fromDate,
      required this.toDate,
      required this.status});

  @override
  final String seCode;
  @override
  final DateTime fromDate;
  @override
  final DateTime toDate;
  @override
  final int? status;

  @override
  String toString() {
    return 'OrderFilter(seCode: $seCode, fromDate: $fromDate, toDate: $toDate, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderFilterImpl &&
            (identical(other.seCode, seCode) || other.seCode == seCode) &&
            (identical(other.fromDate, fromDate) ||
                other.fromDate == fromDate) &&
            (identical(other.toDate, toDate) || other.toDate == toDate) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, seCode, fromDate, toDate, status);

  /// Create a copy of OrderFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderFilterImplCopyWith<_$OrderFilterImpl> get copyWith =>
      __$$OrderFilterImplCopyWithImpl<_$OrderFilterImpl>(this, _$identity);
}

abstract class _OrderFilter implements OrderFilter {
  const factory _OrderFilter(
      {required final String seCode,
      required final DateTime fromDate,
      required final DateTime toDate,
      required final int? status}) = _$OrderFilterImpl;

  @override
  String get seCode;
  @override
  DateTime get fromDate;
  @override
  DateTime get toDate;
  @override
  int? get status;

  /// Create a copy of OrderFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderFilterImplCopyWith<_$OrderFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
