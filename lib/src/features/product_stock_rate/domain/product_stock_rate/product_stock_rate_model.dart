import 'package:freezed_annotation/freezed_annotation.dart';
part 'product_stock_rate_model.freezed.dart';
part 'product_stock_rate_model.g.dart';

@freezed
class ProductStockRate with _$ProductStockRate {
  const factory ProductStockRate({
    @JsonKey(name: 'PARTCODE', defaultValue: '') required String partCode,
    @JsonKey(name: 'ItemName', defaultValue: '') required String name,
    @JsonKey(name: 'ItemCompany', defaultValue: '') required String companyName,
    @JsonKey(name: 'SalesRate', defaultValue: 0) required num rate,
    @JsonKey(name: 'Stock', defaultValue: 0) required num stock,
    @JsonKey(name: 'Unit', defaultValue: '') required String unit,
  }) = _ProductStockRate;

  factory ProductStockRate.fromJson(Map<String, dynamic> json) =>
      _$ProductStockRateFromJson(json);
}
