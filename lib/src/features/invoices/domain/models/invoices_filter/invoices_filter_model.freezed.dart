// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoices_filter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InvoicesFilter _$InvoicesFilterFromJson(Map<String, dynamic> json) {
  return _InvoicesFilter.fromJson(json);
}

/// @nodoc
mixin _$InvoicesFilter {
  String? get invoiceNumber => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;
  List<InvoiceStatus>? get statuses => throw _privateConstructorUsedError;

  /// Serializes this InvoicesFilter to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoicesFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoicesFilterCopyWith<InvoicesFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoicesFilterCopyWith<$Res> {
  factory $InvoicesFilterCopyWith(
          InvoicesFilter value, $Res Function(InvoicesFilter) then) =
      _$InvoicesFilterCopyWithImpl<$Res, InvoicesFilter>;
  @useResult
  $Res call(
      {String? invoiceNumber,
      DateTime? startDate,
      DateTime? endDate,
      List<InvoiceStatus>? statuses});
}

/// @nodoc
class _$InvoicesFilterCopyWithImpl<$Res, $Val extends InvoicesFilter>
    implements $InvoicesFilterCopyWith<$Res> {
  _$InvoicesFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoicesFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoiceNumber = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? statuses = freezed,
  }) {
    return _then(_value.copyWith(
      invoiceNumber: freezed == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      statuses: freezed == statuses
          ? _value.statuses
          : statuses // ignore: cast_nullable_to_non_nullable
              as List<InvoiceStatus>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoicesFilterImplCopyWith<$Res>
    implements $InvoicesFilterCopyWith<$Res> {
  factory _$$InvoicesFilterImplCopyWith(_$InvoicesFilterImpl value,
          $Res Function(_$InvoicesFilterImpl) then) =
      __$$InvoicesFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? invoiceNumber,
      DateTime? startDate,
      DateTime? endDate,
      List<InvoiceStatus>? statuses});
}

/// @nodoc
class __$$InvoicesFilterImplCopyWithImpl<$Res>
    extends _$InvoicesFilterCopyWithImpl<$Res, _$InvoicesFilterImpl>
    implements _$$InvoicesFilterImplCopyWith<$Res> {
  __$$InvoicesFilterImplCopyWithImpl(
      _$InvoicesFilterImpl _value, $Res Function(_$InvoicesFilterImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoicesFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoiceNumber = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
    Object? statuses = freezed,
  }) {
    return _then(_$InvoicesFilterImpl(
      invoiceNumber: freezed == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      statuses: freezed == statuses
          ? _value._statuses
          : statuses // ignore: cast_nullable_to_non_nullable
              as List<InvoiceStatus>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoicesFilterImpl implements _InvoicesFilter {
  const _$InvoicesFilterImpl(
      {this.invoiceNumber,
      this.startDate,
      this.endDate,
      final List<InvoiceStatus>? statuses})
      : _statuses = statuses;

  factory _$InvoicesFilterImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoicesFilterImplFromJson(json);

  @override
  final String? invoiceNumber;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;
  final List<InvoiceStatus>? _statuses;
  @override
  List<InvoiceStatus>? get statuses {
    final value = _statuses;
    if (value == null) return null;
    if (_statuses is EqualUnmodifiableListView) return _statuses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'InvoicesFilter(invoiceNumber: $invoiceNumber, startDate: $startDate, endDate: $endDate, statuses: $statuses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoicesFilterImpl &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            const DeepCollectionEquality().equals(other._statuses, _statuses));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, invoiceNumber, startDate,
      endDate, const DeepCollectionEquality().hash(_statuses));

  /// Create a copy of InvoicesFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoicesFilterImplCopyWith<_$InvoicesFilterImpl> get copyWith =>
      __$$InvoicesFilterImplCopyWithImpl<_$InvoicesFilterImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoicesFilterImplToJson(
      this,
    );
  }
}

abstract class _InvoicesFilter implements InvoicesFilter {
  const factory _InvoicesFilter(
      {final String? invoiceNumber,
      final DateTime? startDate,
      final DateTime? endDate,
      final List<InvoiceStatus>? statuses}) = _$InvoicesFilterImpl;

  factory _InvoicesFilter.fromJson(Map<String, dynamic> json) =
      _$InvoicesFilterImpl.fromJson;

  @override
  String? get invoiceNumber;
  @override
  DateTime? get startDate;
  @override
  DateTime? get endDate;
  @override
  List<InvoiceStatus>? get statuses;

  /// Create a copy of InvoicesFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoicesFilterImplCopyWith<_$InvoicesFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
