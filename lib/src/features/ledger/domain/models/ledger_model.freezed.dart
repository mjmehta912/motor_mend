// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ledger_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Ledger _$LedgerFromJson(Map<String, dynamic> json) {
  return _Ledger.fromJson(json);
}

/// @nodoc
mixin _$Ledger {
  @JsonKey(name: 'ID')
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'DATE', defaultValue: '')
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'INVNO', defaultValue: '')
  String get number => throw _privateConstructorUsedError;
  @JsonKey(name: 'REMARKS', defaultValue: '')
  String get remarks => throw _privateConstructorUsedError;
  @JsonKey(name: 'PNAMEC', defaultValue: '')
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'Debit')
  num? get debit => throw _privateConstructorUsedError;
  @JsonKey(name: 'Credit')
  num? get credit => throw _privateConstructorUsedError;
  @JsonKey(name: 'BALANCE', defaultValue: '')
  String get balance => throw _privateConstructorUsedError;

  /// Serializes this Ledger to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Ledger
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LedgerCopyWith<Ledger> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LedgerCopyWith<$Res> {
  factory $LedgerCopyWith(Ledger value, $Res Function(Ledger) then) =
      _$LedgerCopyWithImpl<$Res, Ledger>;
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int id,
      @JsonKey(name: 'DATE', defaultValue: '') String date,
      @JsonKey(name: 'INVNO', defaultValue: '') String number,
      @JsonKey(name: 'REMARKS', defaultValue: '') String remarks,
      @JsonKey(name: 'PNAMEC', defaultValue: '') String? type,
      @JsonKey(name: 'Debit') num? debit,
      @JsonKey(name: 'Credit') num? credit,
      @JsonKey(name: 'BALANCE', defaultValue: '') String balance});
}

/// @nodoc
class _$LedgerCopyWithImpl<$Res, $Val extends Ledger>
    implements $LedgerCopyWith<$Res> {
  _$LedgerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Ledger
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? number = null,
    Object? remarks = null,
    Object? type = freezed,
    Object? debit = freezed,
    Object? credit = freezed,
    Object? balance = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      remarks: null == remarks
          ? _value.remarks
          : remarks // ignore: cast_nullable_to_non_nullable
              as String,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      debit: freezed == debit
          ? _value.debit
          : debit // ignore: cast_nullable_to_non_nullable
              as num?,
      credit: freezed == credit
          ? _value.credit
          : credit // ignore: cast_nullable_to_non_nullable
              as num?,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LedgerImplCopyWith<$Res> implements $LedgerCopyWith<$Res> {
  factory _$$LedgerImplCopyWith(
          _$LedgerImpl value, $Res Function(_$LedgerImpl) then) =
      __$$LedgerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'ID') int id,
      @JsonKey(name: 'DATE', defaultValue: '') String date,
      @JsonKey(name: 'INVNO', defaultValue: '') String number,
      @JsonKey(name: 'REMARKS', defaultValue: '') String remarks,
      @JsonKey(name: 'PNAMEC', defaultValue: '') String? type,
      @JsonKey(name: 'Debit') num? debit,
      @JsonKey(name: 'Credit') num? credit,
      @JsonKey(name: 'BALANCE', defaultValue: '') String balance});
}

/// @nodoc
class __$$LedgerImplCopyWithImpl<$Res>
    extends _$LedgerCopyWithImpl<$Res, _$LedgerImpl>
    implements _$$LedgerImplCopyWith<$Res> {
  __$$LedgerImplCopyWithImpl(
      _$LedgerImpl _value, $Res Function(_$LedgerImpl) _then)
      : super(_value, _then);

  /// Create a copy of Ledger
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? number = null,
    Object? remarks = null,
    Object? type = freezed,
    Object? debit = freezed,
    Object? credit = freezed,
    Object? balance = null,
  }) {
    return _then(_$LedgerImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      remarks: null == remarks
          ? _value.remarks
          : remarks // ignore: cast_nullable_to_non_nullable
              as String,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      debit: freezed == debit
          ? _value.debit
          : debit // ignore: cast_nullable_to_non_nullable
              as num?,
      credit: freezed == credit
          ? _value.credit
          : credit // ignore: cast_nullable_to_non_nullable
              as num?,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LedgerImpl implements _Ledger {
  const _$LedgerImpl(
      {@JsonKey(name: 'ID') required this.id,
      @JsonKey(name: 'DATE', defaultValue: '') required this.date,
      @JsonKey(name: 'INVNO', defaultValue: '') required this.number,
      @JsonKey(name: 'REMARKS', defaultValue: '') required this.remarks,
      @JsonKey(name: 'PNAMEC', defaultValue: '') required this.type,
      @JsonKey(name: 'Debit') this.debit,
      @JsonKey(name: 'Credit') this.credit,
      @JsonKey(name: 'BALANCE', defaultValue: '') required this.balance});

  factory _$LedgerImpl.fromJson(Map<String, dynamic> json) =>
      _$$LedgerImplFromJson(json);

  @override
  @JsonKey(name: 'ID')
  final int id;
  @override
  @JsonKey(name: 'DATE', defaultValue: '')
  final String date;
  @override
  @JsonKey(name: 'INVNO', defaultValue: '')
  final String number;
  @override
  @JsonKey(name: 'REMARKS', defaultValue: '')
  final String remarks;
  @override
  @JsonKey(name: 'PNAMEC', defaultValue: '')
  final String? type;
  @override
  @JsonKey(name: 'Debit')
  final num? debit;
  @override
  @JsonKey(name: 'Credit')
  final num? credit;
  @override
  @JsonKey(name: 'BALANCE', defaultValue: '')
  final String balance;

  @override
  String toString() {
    return 'Ledger(id: $id, date: $date, number: $number, remarks: $remarks, type: $type, debit: $debit, credit: $credit, balance: $balance)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LedgerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.remarks, remarks) || other.remarks == remarks) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.debit, debit) || other.debit == debit) &&
            (identical(other.credit, credit) || other.credit == credit) &&
            (identical(other.balance, balance) || other.balance == balance));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, date, number, remarks, type, debit, credit, balance);

  /// Create a copy of Ledger
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LedgerImplCopyWith<_$LedgerImpl> get copyWith =>
      __$$LedgerImplCopyWithImpl<_$LedgerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LedgerImplToJson(
      this,
    );
  }
}

abstract class _Ledger implements Ledger {
  const factory _Ledger(
      {@JsonKey(name: 'ID') required final int id,
      @JsonKey(name: 'DATE', defaultValue: '') required final String date,
      @JsonKey(name: 'INVNO', defaultValue: '') required final String number,
      @JsonKey(name: 'REMARKS', defaultValue: '') required final String remarks,
      @JsonKey(name: 'PNAMEC', defaultValue: '') required final String? type,
      @JsonKey(name: 'Debit') final num? debit,
      @JsonKey(name: 'Credit') final num? credit,
      @JsonKey(name: 'BALANCE', defaultValue: '')
      required final String balance}) = _$LedgerImpl;

  factory _Ledger.fromJson(Map<String, dynamic> json) = _$LedgerImpl.fromJson;

  @override
  @JsonKey(name: 'ID')
  int get id;
  @override
  @JsonKey(name: 'DATE', defaultValue: '')
  String get date;
  @override
  @JsonKey(name: 'INVNO', defaultValue: '')
  String get number;
  @override
  @JsonKey(name: 'REMARKS', defaultValue: '')
  String get remarks;
  @override
  @JsonKey(name: 'PNAMEC', defaultValue: '')
  String? get type;
  @override
  @JsonKey(name: 'Debit')
  num? get debit;
  @override
  @JsonKey(name: 'Credit')
  num? get credit;
  @override
  @JsonKey(name: 'BALANCE', defaultValue: '')
  String get balance;

  /// Create a copy of Ledger
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LedgerImplCopyWith<_$LedgerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
