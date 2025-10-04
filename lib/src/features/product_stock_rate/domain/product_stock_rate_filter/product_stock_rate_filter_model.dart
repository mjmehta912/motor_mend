import 'package:auto_parts/src/features/search/domain/models/company_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'product_stock_rate_filter_model.freezed.dart';

@freezed
class ProductStockRateFilter with _$ProductStockRateFilter {
  const factory ProductStockRateFilter({
    required String searchText,
    required List<Company> selectedCompanies,
  }) = _ProductStockRateFilter;
}
