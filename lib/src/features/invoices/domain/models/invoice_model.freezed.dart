// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Invoice _$InvoiceFromJson(Map<String, dynamic> json) {
  return _Invoice.fromJson(json);
}

/// @nodoc
mixin _$Invoice {
  @JsonKey(name: 'INVNO')
  String get id => throw _privateConstructorUsedError; // required String name,
  @JsonKey(name: 'AMOUNT')
  num get amount => throw _privateConstructorUsedError;
  @JsonKey(name: 'Date')
  String? get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'YearID')
  num get yearId => throw _privateConstructorUsedError;
  @JsonKey(name: 'BOOKCODE')
  String get bookCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'DBC')
  String get dbc => throw _privateConstructorUsedError;
  @JsonKey(name: 'STATUS')
  String? get status => throw _privateConstructorUsedError;

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceCopyWith<Invoice> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceCopyWith<$Res> {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) then) =
      _$InvoiceCopyWithImpl<$Res, Invoice>;
  @useResult
  $Res call(
      {@JsonKey(name: 'INVNO') String id,
      @JsonKey(name: 'AMOUNT') num amount,
      @JsonKey(name: 'Date') String? date,
      @JsonKey(name: 'YearID') num yearId,
      @JsonKey(name: 'BOOKCODE') String bookCode,
      @JsonKey(name: 'DBC') String dbc,
      @JsonKey(name: 'STATUS') String? status});
}

/// @nodoc
class _$InvoiceCopyWithImpl<$Res, $Val extends Invoice>
    implements $InvoiceCopyWith<$Res> {
  _$InvoiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? date = freezed,
    Object? yearId = null,
    Object? bookCode = null,
    Object? dbc = null,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      yearId: null == yearId
          ? _value.yearId
          : yearId // ignore: cast_nullable_to_non_nullable
              as num,
      bookCode: null == bookCode
          ? _value.bookCode
          : bookCode // ignore: cast_nullable_to_non_nullable
              as String,
      dbc: null == dbc
          ? _value.dbc
          : dbc // ignore: cast_nullable_to_non_nullable
              as String,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceImplCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$$InvoiceImplCopyWith(
          _$InvoiceImpl value, $Res Function(_$InvoiceImpl) then) =
      __$$InvoiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'INVNO') String id,
      @JsonKey(name: 'AMOUNT') num amount,
      @JsonKey(name: 'Date') String? date,
      @JsonKey(name: 'YearID') num yearId,
      @JsonKey(name: 'BOOKCODE') String bookCode,
      @JsonKey(name: 'DBC') String dbc,
      @JsonKey(name: 'STATUS') String? status});
}

/// @nodoc
class __$$InvoiceImplCopyWithImpl<$Res>
    extends _$InvoiceCopyWithImpl<$Res, _$InvoiceImpl>
    implements _$$InvoiceImplCopyWith<$Res> {
  __$$InvoiceImplCopyWithImpl(
      _$InvoiceImpl _value, $Res Function(_$InvoiceImpl) _then)
      : super(_value, _then);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? date = freezed,
    Object? yearId = null,
    Object? bookCode = null,
    Object? dbc = null,
    Object? status = freezed,
  }) {
    return _then(_$InvoiceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      yearId: null == yearId
          ? _value.yearId
          : yearId // ignore: cast_nullable_to_non_nullable
              as num,
      bookCode: null == bookCode
          ? _value.bookCode
          : bookCode // ignore: cast_nullable_to_non_nullable
              as String,
      dbc: null == dbc
          ? _value.dbc
          : dbc // ignore: cast_nullable_to_non_nullable
              as String,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$InvoiceImpl implements _Invoice {
  const _$InvoiceImpl(
      {@JsonKey(name: 'INVNO') required this.id,
      @JsonKey(name: 'AMOUNT') required this.amount,
      @JsonKey(name: 'Date') required this.date,
      @JsonKey(name: 'YearID') required this.yearId,
      @JsonKey(name: 'BOOKCODE') required this.bookCode,
      @JsonKey(name: 'DBC') required this.dbc,
      @JsonKey(name: 'STATUS') required this.status});

  factory _$InvoiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceImplFromJson(json);

  @override
  @JsonKey(name: 'INVNO')
  final String id;
// required String name,
  @override
  @JsonKey(name: 'AMOUNT')
  final num amount;
  @override
  @JsonKey(name: 'Date')
  final String? date;
  @override
  @JsonKey(name: 'YearID')
  final num yearId;
  @override
  @JsonKey(name: 'BOOKCODE')
  final String bookCode;
  @override
  @JsonKey(name: 'DBC')
  final String dbc;
  @override
  @JsonKey(name: 'STATUS')
  final String? status;

  @override
  String toString() {
    return 'Invoice(id: $id, amount: $amount, date: $date, yearId: $yearId, bookCode: $bookCode, dbc: $dbc, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.yearId, yearId) || other.yearId == yearId) &&
            (identical(other.bookCode, bookCode) ||
                other.bookCode == bookCode) &&
            (identical(other.dbc, dbc) || other.dbc == dbc) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, amount, date, yearId, bookCode, dbc, status);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      __$$InvoiceImplCopyWithImpl<_$InvoiceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceImplToJson(
      this,
    );
  }
}

abstract class _Invoice implements Invoice {
  const factory _Invoice(
      {@JsonKey(name: 'INVNO') required final String id,
      @JsonKey(name: 'AMOUNT') required final num amount,
      @JsonKey(name: 'Date') required final String? date,
      @JsonKey(name: 'YearID') required final num yearId,
      @JsonKey(name: 'BOOKCODE') required final String bookCode,
      @JsonKey(name: 'DBC') required final String dbc,
      @JsonKey(name: 'STATUS') required final String? status}) = _$InvoiceImpl;

  factory _Invoice.fromJson(Map<String, dynamic> json) = _$InvoiceImpl.fromJson;

  @override
  @JsonKey(name: 'INVNO')
  String get id; // required String name,
  @override
  @JsonKey(name: 'AMOUNT')
  num get amount;
  @override
  @JsonKey(name: 'Date')
  String? get date;
  @override
  @JsonKey(name: 'YearID')
  num get yearId;
  @override
  @JsonKey(name: 'BOOKCODE')
  String get bookCode;
  @override
  @JsonKey(name: 'DBC')
  String get dbc;
  @override
  @JsonKey(name: 'STATUS')
  String? get status;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
