// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_products_filter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SearchProductsFilter {
  String get searchText => throw _privateConstructorUsedError;
  List<Company> get selectedCompanies => throw _privateConstructorUsedError;

  /// Create a copy of SearchProductsFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SearchProductsFilterCopyWith<SearchProductsFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SearchProductsFilterCopyWith<$Res> {
  factory $SearchProductsFilterCopyWith(SearchProductsFilter value,
          $Res Function(SearchProductsFilter) then) =
      _$SearchProductsFilterCopyWithImpl<$Res, SearchProductsFilter>;
  @useResult
  $Res call({String searchText, List<Company> selectedCompanies});
}

/// @nodoc
class _$SearchProductsFilterCopyWithImpl<$Res,
        $Val extends SearchProductsFilter>
    implements $SearchProductsFilterCopyWith<$Res> {
  _$SearchProductsFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SearchProductsFilter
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
abstract class _$$SearchProductsFilterImplCopyWith<$Res>
    implements $SearchProductsFilterCopyWith<$Res> {
  factory _$$SearchProductsFilterImplCopyWith(_$SearchProductsFilterImpl value,
          $Res Function(_$SearchProductsFilterImpl) then) =
      __$$SearchProductsFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String searchText, List<Company> selectedCompanies});
}

/// @nodoc
class __$$SearchProductsFilterImplCopyWithImpl<$Res>
    extends _$SearchProductsFilterCopyWithImpl<$Res, _$SearchProductsFilterImpl>
    implements _$$SearchProductsFilterImplCopyWith<$Res> {
  __$$SearchProductsFilterImplCopyWithImpl(_$SearchProductsFilterImpl _value,
      $Res Function(_$SearchProductsFilterImpl) _then)
      : super(_value, _then);

  /// Create a copy of SearchProductsFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchText = null,
    Object? selectedCompanies = null,
  }) {
    return _then(_$SearchProductsFilterImpl(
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

class _$SearchProductsFilterImpl implements _SearchProductsFilter {
  const _$SearchProductsFilterImpl(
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
    return 'SearchProductsFilter(searchText: $searchText, selectedCompanies: $selectedCompanies)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchProductsFilterImpl &&
            (identical(other.searchText, searchText) ||
                other.searchText == searchText) &&
            const DeepCollectionEquality()
                .equals(other._selectedCompanies, _selectedCompanies));
  }

  @override
  int get hashCode => Object.hash(runtimeType, searchText,
      const DeepCollectionEquality().hash(_selectedCompanies));

  /// Create a copy of SearchProductsFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchProductsFilterImplCopyWith<_$SearchProductsFilterImpl>
      get copyWith =>
          __$$SearchProductsFilterImplCopyWithImpl<_$SearchProductsFilterImpl>(
              this, _$identity);
}

abstract class _SearchProductsFilter implements SearchProductsFilter {
  const factory _SearchProductsFilter(
          {required final String searchText,
          required final List<Company> selectedCompanies}) =
      _$SearchProductsFilterImpl;

  @override
  String get searchText;
  @override
  List<Company> get selectedCompanies;

  /// Create a copy of SearchProductsFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchProductsFilterImplCopyWith<_$SearchProductsFilterImpl>
      get copyWith => throw _privateConstructorUsedError;
}
