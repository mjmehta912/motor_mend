// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_stock_rate_filter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProductStockRateFilter {
  String get searchText => throw _privateConstructorUsedError;
  List<Company> get selectedCompanies => throw _privateConstructorUsedError;

  /// Create a copy of ProductStockRateFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductStockRateFilterCopyWith<ProductStockRateFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductStockRateFilterCopyWith<$Res> {
  factory $ProductStockRateFilterCopyWith(ProductStockRateFilter value,
          $Res Function(ProductStockRateFilter) then) =
      _$ProductStockRateFilterCopyWithImpl<$Res, ProductStockRateFilter>;
  @useResult
  $Res call({String searchText, List<Company> selectedCompanies});
}

/// @nodoc
class _$ProductStockRateFilterCopyWithImpl<$Res,
        $Val extends ProductStockRateFilter>
    implements $ProductStockRateFilterCopyWith<$Res> {
  _$ProductStockRateFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProductStockRateFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchText = null,
    Object? selectedCompanies = null,
  }) {
    return _then(_value.copyWith(
      searchText: null == searchText
          ? _value.searchText
          : searchText // ignore: cast_nullable_to_non_nullable
              as String,
      selectedCompanies: null == selectedCompanies
          ? _value.selectedCompanies
          : selectedCompanies // ignore: cast_nullable_to_non_nullable
              as List<Company>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductStockRateFilterImplCopyWith<$Res>
    implements $ProductStockRateFilterCopyWith<$Res> {
  factory _$$ProductStockRateFilterImplCopyWith(
          _$ProductStockRateFilterImpl value,
          $Res Function(_$ProductStockRateFilterImpl) then) =
      __$$ProductStockRateFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String searchText, List<Company> selectedCompanies});
}

/// @nodoc
class __$$ProductStockRateFilterImplCopyWithImpl<$Res>
    extends _$ProductStockRateFilterCopyWithImpl<$Res,
        _$ProductStockRateFilterImpl>
    implements _$$ProductStockRateFilterImplCopyWith<$Res> {
  __$$ProductStockRateFilterImplCopyWithImpl(
      _$ProductStockRateFilterImpl _value,
      $Res Function(_$ProductStockRateFilterImpl) _then)
      : super(_value, _then);

  /// Create a copy of ProductStockRateFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchText = null,
    Object? selectedCompanies = null,
  }) {
    return _then(_$ProductStockRateFilterImpl(
      searchText: null == searchText
          ? _value.searchText
          : searchText // ignore: cast_nullable_to_non_nullable
              as String,
      selectedCompanies: null == selectedCompanies
          ? _value._selectedCompanies
          : selectedCompanies // ignore: cast_nullable_to_non_nullable
              as List<Company>,
    ));
  }
}

/// @nodoc

class _$ProductStockRateFilterImpl implements _ProductStockRateFilter {
  const _$ProductStockRateFilterImpl(
      {required this.searchText,
      required final List<Company> selectedCompanies})
      : _selectedCompanies = selectedCompanies;

  @override
  final String searchText;
  final List<Company> _selectedCompanies;
  @override
  List<Company> get selectedCompanies {
    if (_selectedCompanies is EqualUnmodifiableListView)
      return _selectedCompanies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedCompanies);
  }

  @override
  String toString() {
    return 'ProductStockRateFilter(searchText: $searchText, selectedCompanies: $selectedCompanies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductStockRateFilterImpl &&
            (identical(other.searchText, searchText) ||
                other.searchText == searchText) &&
            const DeepCollectionEquality()
                .equals(other._selectedCompanies, _selectedCompanies));
  }

  @override
  int get hashCode => Object.hash(runtimeType, searchText,
      const DeepCollectionEquality().hash(_selectedCompanies));

  /// Create a copy of ProductStockRateFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductStockRateFilterImplCopyWith<_$ProductStockRateFilterImpl>
      get copyWith => __$$ProductStockRateFilterImplCopyWithImpl<
          _$ProductStockRateFilterImpl>(this, _$identity);
}

abstract class _ProductStockRateFilter implements ProductStockRateFilter {
  const factory _ProductStockRateFilter(
          {required final String searchText,
          required final List<Company> selectedCompanies}) =
      _$ProductStockRateFilterImpl;

  @override
  String get searchText;
  @override
  List<Company> get selectedCompanies;

  /// Create a copy of ProductStockRateFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductStockRateFilterImplCopyWith<_$ProductStockRateFilterImpl>
      get copyWith => throw _privateConstructorUsedError;
}
