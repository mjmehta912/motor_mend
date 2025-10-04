// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ledger_filter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LedgerFilter _$LedgerFilterFromJson(Map<String, dynamic> json) {
  return _LedgerFilter.fromJson(json);
}

/// @nodoc
mixin _$LedgerFilter {
  DateTime? get startDate => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this LedgerFilter to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LedgerFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LedgerFilterCopyWith<LedgerFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LedgerFilterCopyWith<$Res> {
  factory $LedgerFilterCopyWith(
          LedgerFilter value, $Res Function(LedgerFilter) then) =
      _$LedgerFilterCopyWithImpl<$Res, LedgerFilter>;
  @useResult
  $Res call({DateTime? startDate, DateTime? endDate});
}

/// @nodoc
class _$LedgerFilterCopyWithImpl<$Res, $Val extends LedgerFilter>
    implements $LedgerFilterCopyWith<$Res> {
  _$LedgerFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LedgerFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(_value.copyWith(
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LedgerFilterImplCopyWith<$Res>
    implements $LedgerFilterCopyWith<$Res> {
  factory _$$LedgerFilterImplCopyWith(
          _$LedgerFilterImpl value, $Res Function(_$LedgerFilterImpl) then) =
      __$$LedgerFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime? startDate, DateTime? endDate});
}

/// @nodoc
class __$$LedgerFilterImplCopyWithImpl<$Res>
    extends _$LedgerFilterCopyWithImpl<$Res, _$LedgerFilterImpl>
    implements _$$LedgerFilterImplCopyWith<$Res> {
  __$$LedgerFilterImplCopyWithImpl(
      _$LedgerFilterImpl _value, $Res Function(_$LedgerFilterImpl) _then)
      : super(_value, _then);

  /// Create a copy of LedgerFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(_$LedgerFilterImpl(
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LedgerFilterImpl implements _LedgerFilter {
  const _$LedgerFilterImpl({this.startDate, this.endDate});

  factory _$LedgerFilterImpl.fromJson(Map<String, dynamic> json) =>
      _$$LedgerFilterImplFromJson(json);

  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;

  @override
  String toString() {
    return 'LedgerFilter(startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LedgerFilterImpl &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startDate, endDate);

  /// Create a copy of LedgerFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LedgerFilterImplCopyWith<_$LedgerFilterImpl> get copyWith =>
      __$$LedgerFilterImplCopyWithImpl<_$LedgerFilterImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LedgerFilterImplToJson(
      this,
    );
  }
}

abstract class _LedgerFilter implements LedgerFilter {
  const factory _LedgerFilter(
      {final DateTime? startDate,
      final DateTime? endDate}) = _$LedgerFilterImpl;

  factory _LedgerFilter.fromJson(Map<String, dynamic> json) =
      _$LedgerFilterImpl.fromJson;

  @override
  DateTime? get startDate;
  @override
  DateTime? get endDate;

  /// Create a copy of LedgerFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LedgerFilterImplCopyWith<_$LedgerFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
