// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'salesman_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Salesman _$SalesmanFromJson(Map<String, dynamic> json) {
  return _Salesman.fromJson(json);
}

/// @nodoc
mixin _$Salesman {
  @JsonKey(name: 'SECODE')
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'SENAME')
  String get name => throw _privateConstructorUsedError;

  /// Serializes this Salesman to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Salesman
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SalesmanCopyWith<Salesman> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SalesmanCopyWith<$Res> {
  factory $SalesmanCopyWith(Salesman value, $Res Function(Salesman) then) =
      _$SalesmanCopyWithImpl<$Res, Salesman>;
  @useResult
  $Res call(
      {@JsonKey(name: 'SECODE') String id,
      @JsonKey(name: 'SENAME') String name});
}

/// @nodoc
class _$SalesmanCopyWithImpl<$Res, $Val extends Salesman>
    implements $SalesmanCopyWith<$Res> {
  _$SalesmanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Salesman
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SalesmanImplCopyWith<$Res>
    implements $SalesmanCopyWith<$Res> {
  factory _$$SalesmanImplCopyWith(
          _$SalesmanImpl value, $Res Function(_$SalesmanImpl) then) =
      __$$SalesmanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'SECODE') String id,
      @JsonKey(name: 'SENAME') String name});
}

/// @nodoc
class __$$SalesmanImplCopyWithImpl<$Res>
    extends _$SalesmanCopyWithImpl<$Res, _$SalesmanImpl>
    implements _$$SalesmanImplCopyWith<$Res> {
  __$$SalesmanImplCopyWithImpl(
      _$SalesmanImpl _value, $Res Function(_$SalesmanImpl) _then)
      : super(_value, _then);

  /// Create a copy of Salesman
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$SalesmanImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SalesmanImpl implements _Salesman {
  const _$SalesmanImpl(
      {@JsonKey(name: 'SECODE') required this.id,
      @JsonKey(name: 'SENAME') required this.name});

  factory _$SalesmanImpl.fromJson(Map<String, dynamic> json) =>
      _$$SalesmanImplFromJson(json);

  @override
  @JsonKey(name: 'SECODE')
  final String id;
  @override
  @JsonKey(name: 'SENAME')
  final String name;

  @override
  String toString() {
    return 'Salesman(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SalesmanImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of Salesman
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SalesmanImplCopyWith<_$SalesmanImpl> get copyWith =>
      __$$SalesmanImplCopyWithImpl<_$SalesmanImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SalesmanImplToJson(
      this,
    );
  }
}

abstract class _Salesman implements Salesman {
  const factory _Salesman(
      {@JsonKey(name: 'SECODE') required final String id,
      @JsonKey(name: 'SENAME') required final String name}) = _$SalesmanImpl;

  factory _Salesman.fromJson(Map<String, dynamic> json) =
      _$SalesmanImpl.fromJson;

  @override
  @JsonKey(name: 'SECODE')
  String get id;
  @override
  @JsonKey(name: 'SENAME')
  String get name;

  /// Create a copy of Salesman
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SalesmanImplCopyWith<_$SalesmanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
