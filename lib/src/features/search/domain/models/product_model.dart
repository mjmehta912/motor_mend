import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class Product with _$Product {
  const factory Product({
    @JsonKey(name: 'ICODE') required String id,
    @JsonKey(name: 'ItemName', defaultValue: '') required String name,
    @JsonKey(name: 'PARTCODE', defaultValue: '') required String partNumber,
    @JsonKey(name: 'ItemCompany', defaultValue: '') required String companyName,
    @JsonKey(name: 'CartQty', defaultValue: 0) required int cartQnty,
  }) = _Product;

  factory Product.fromJson(Map<String, Object?> json) =>
      _$ProductFromJson(json);
}
