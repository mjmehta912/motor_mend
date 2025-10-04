import 'package:auto_parts/src/features/search/domain/models/company_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'search_products_filter_model.freezed.dart';

@freezed
class SearchProductsFilter with _$SearchProductsFilter {
  const factory SearchProductsFilter({
    required String searchText,
    required List<Company> selectedCompanies,
  }) = _SearchProductsFilter;
}
